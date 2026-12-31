INSERT INTO topics (slug, title, path, description) VALUES ('computer-vision', $$Computer vision$$, ARRAY['Artificial Intelligence', 'Deep learning'], $$How machines make sense of images: pixels and filters, downsampling, finding and outlining objects, how results are scored, vision transformers, learning without labels, shortcuts and attacks, and the geometry of depth, motion and colour.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'same-object-different-pixels', 'easy',
         $$One photo shows a cat in bright sun. Another shows the same cat in the same pose in deep shade. Why is comparing the photos pixel by pixel a poor way to see that they match?$$,
         $$To a computer, an image is a grid of brightness numbers. Light, viewpoint and pose can change almost all of them while the object stays the same.$$,
         'https://cs231n.github.io/classification/#image-classification',
         ARRAY['pixels', 'lighting']
  FROM topics WHERE slug = 'computer-vision'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The two photos must contain different numbers of pixels$$, false),
  (1, $$Most of the numbers differ although the cat is the same$$, true),
  (2, $$A computer cannot store the brightness of a dark pixel$$, false),
  (3, $$Pixels hold colours, and a cat in shade has no colour$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'detection-adds-location', 'easy',
         $$An image classifier gives one label for a whole photo. What does an object detector give?$$,
         $$A detector has to say what is there and where it is, usually with one box for each object. The number of objects can differ from photo to photo.$$,
         'https://visionbook.mit.edu/object_recognition_v3.html#object-localization',
         ARRAY['detection', 'classification']
  FROM topics WHERE slug = 'computer-vision'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A sharper copy of the photo with the objects made clearer$$, false),
  (1, $$A label for the photo and a reason in words$$, false),
  (2, $$A list of similar photos, with the closest match first$$, false),
  (3, $$A label and a position for each object it finds$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'blur-costs-detail', 'easy',
         $$Blurring a photo replaces each pixel with an average of its neighbourhood. This reduces random noise. What is the cost?$$,
         $$Averaging smooths out any quick change from pixel to pixel. It cannot tell noise from fine texture or a sharp edge, so all of them are softened.$$,
         'https://visionbook.mit.edu/blurring_2.html#introduction',
         ARRAY['filters', 'blur']
  FROM topics WHERE slug = 'computer-vision'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The colours become more vivid$$, false),
  (1, $$Fine detail in the photo is lost as well$$, true),
  (2, $$Broad, smooth areas turn into sharp edges$$, false),
  (3, $$The photo becomes darker overall$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'semantic-versus-instance', 'easy',
         $$Two dogs overlap in a photo. What does instance segmentation tell you that semantic segmentation does not?$$,
         $$Semantic segmentation gives each pixel a class, so touching dogs merge into one region marked "dog". Instance segmentation gives each dog its own mask.$$,
         'https://visionbook.mit.edu/object_recognition_v3.html#instance-segmentation',
         ARRAY['segmentation']
  FROM topics WHERE slug = 'computer-vision'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$What breed the dogs are$$, false),
  (1, $$How far each dog is from the camera$$, false),
  (2, $$Which pixels show dog and which show background$$, false),
  (3, $$Which dog each pixel belongs to$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'intersection-over-union', 'easy',
         $$How is the intersection over union (IoU) of two boxes worked out?$$,
         $$IoU is 1 when the boxes are identical and 0 when they do not overlap. Dividing by the combined area means that a huge box does not score well just by covering the target.$$,
         'https://d2l.ai/chapter_computer-vision/anchor.html#intersection-over-union-iou',
         ARRAY['iou', 'detection']
  FROM topics WHERE slug = 'computer-vision'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The area of the smaller box, divided by the area of the larger box$$, false),
  (1, $$The area they share, divided by the area of the smaller box$$, false),
  (2, $$The distance between their centres, divided by the width of the image$$, false),
  (3, $$The area they share, divided by the area they cover together$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'non-maximum-suppression', 'easy',
         $$A detector often draws several overlapping boxes around one object. How does non-maximum suppression tidy this up?$$,
         $$It takes the most confident box, removes others that overlap it strongly, and then repeats with the next box that is left.$$,
         'https://d2l.ai/chapter_computer-vision/anchor.html#sec-predicting-bounding-boxes-nms',
         ARRAY['non-maximum-suppression', 'detection']
  FROM topics WHERE slug = 'computer-vision'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It keeps the most confident box and drops those that overlap it a lot$$, true),
  (1, $$It replaces all the boxes with one large box that contains every one of them$$, false),
  (2, $$It shrinks the boxes until none of them overlap$$, false),
  (3, $$It keeps the smallest box, since that fits the object most tightly$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'perspective-size-and-distance', 'easy',
         $$A person faces a simple pinhole camera and moves straight back to twice the distance. How tall is the person in the new image?$$,
         $$In perspective, image size is proportional to real size divided by distance. Doubling the distance therefore halves the height in the image.$$,
         'https://visionbook.mit.edu/imaging.html#image-formation-by-perspective-projection',
         ARRAY['perspective', 'camera-geometry']
  FROM topics WHERE slug = 'computer-vision'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Half as tall as before$$, true),
  (1, $$Three quarters as tall$$, false),
  (2, $$A quarter as tall$$, false),
  (3, $$Just as tall, but less sharp$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'image-patches-as-tokens', 'easy',
         $$A transformer works on a sequence of tokens. How does a standard vision transformer turn an image into one?$$,
         $$Each patch is flattened and mapped to a vector, which plays the part that a word token plays in text. Using single pixels would make the sequence far too long.$$,
         'https://d2l.ai/chapter_transformers/vision-transformer.html#patches-as-tokens-patchembedding',
         ARRAY['vision-transformers', 'patches']
  FROM topics WHERE slug = 'computer-vision'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It finds the objects first and makes one token for each of them$$, false),
  (1, $$It writes a caption for the image, one token per word$$, false),
  (2, $$It sorts the pixels from dark to light and groups equal ones$$, false),
  (3, $$It cuts the image into small patches and makes each one a token$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'blur-before-finding-edges', 'medium',
         $$An edge filter subtracts neighbouring pixels to find sudden changes in brightness. Why is a noisy photo usually blurred slightly first?$$,
         $$Neighbouring pixels are usually almost equal, so their true difference is tiny. Noise differs from pixel to pixel, so it survives the subtraction and can swamp the result.$$,
         'https://visionbook.mit.edu/derivatives.html#gaussian-derivatives',
         ARRAY['edges', 'noise']
  FROM topics WHERE slug = 'computer-vision'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Subtracting neighbours removes most of the picture but not the noise$$, true),
  (1, $$Blurring makes the real edges steeper, so that they stand out more$$, false),
  (2, $$The filter can only subtract pixels that have the same brightness$$, false),
  (3, $$Blurring adds the missing pixels that the filter needs at the borders$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'padding-protects-borders', 'medium',
         $$A 5x5 filter slides over an image one pixel at a time, only where it fits completely inside. What happens to information in the corners?$$,
         $$A pixel in the middle falls under the filter in 25 positions, but a corner pixel in only one. Adding a border of extra pixels, called padding, reduces this imbalance.$$,
         'https://d2l.ai/chapter_convolutional-neural-networks/padding-and-strides.html#boundary-pixels',
         ARRAY['padding', 'convolution']
  FROM topics WHERE slug = 'computer-vision'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It passes through unchanged, as no filter reaches it$$, false),
  (1, $$It is counted several times, so the corners look brighter$$, false),
  (2, $$It is copied to the opposite side of the image$$, false),
  (3, $$It affects far fewer outputs than information in the middle$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'blur-before-shrinking', 'medium',
         $$A photo of finely striped cloth is shrunk by keeping every fourth pixel. Broad stripes appear that are not on the cloth. What should have been done?$$,
         $$This is aliasing: samples taken too far apart make a fine pattern look like a coarse one. Blurring first removes patterns too fine for the smaller image to show.$$,
         'https://visionbook.mit.edu/upsamplig_downsampling_2.html#anti-aliasing-filters',
         ARRAY['aliasing', 'downsampling']
  FROM topics WHERE slug = 'computer-vision'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Blur the small photo after dropping pixels$$, false),
  (1, $$Blur the photo before dropping pixels$$, true),
  (2, $$Sharpen the photo before dropping pixels$$, false),
  (3, $$Keep every fifth pixel, not every fourth$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'equivariant-output', 'medium',
         $$A photo is shifted a little to the right, and the cat stays fully in view. Which output should shift with it, and not stay the same?$$,
         $$An output that moves with the input is called equivariant. An output that stays the same is called invariant, which is right for questions such as "is there a cat?".$$,
         'https://d2l.ai/chapter_convolutional-neural-networks/why-conv.html#equivariance-and-invariance',
         ARRAY['equivariance', 'invariance']
  FROM topics WHERE slug = 'computer-vision'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A label that says whether there is a cat$$, false),
  (1, $$A score for how likely it is that the cat is a Siamese$$, false),
  (2, $$A mask that marks the cat's pixels$$, true),
  (3, $$A count of the cats in the photo$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'duplicate-boxes-count-as-errors', 'medium',
         $$A photo contains one car. A detector draws three separate boxes around it, all very accurate. How does the usual scoring treat them?$$,
         $$Each real object can be matched only once. The spare boxes count as false detections, which lowers precision, so a detector gains nothing by repeating itself.$$,
         'https://visionbook.mit.edu/object_recognition_v3.html#evaluation-1',
         ARRAY['precision-recall', 'detection']
  FROM topics WHERE slug = 'computer-vision'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$One is correct and the other two are false detections$$, true),
  (1, $$They are averaged into one box, which is then scored$$, false),
  (2, $$All three are correct, as each fits the car$$, false),
  (3, $$All three are false, as they disagree$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'encoder-decoder-skip-connections', 'medium',
         $$A segmentation network shrinks its feature maps to a small grid, then enlarges them to label every pixel. What do skip connections from the shrinking half to the enlarging half add?$$,
         $$The small grid is good for judging what is in the image but has lost exact positions. The earlier, larger maps still hold them, which allows sharp outlines.$$,
         'https://visionbook.mit.edu/convolutional_neural_nets.html#sec-convolutional_neural_nets-unet',
         ARRAY['encoder-decoder', 'skip-connections']
  FROM topics WHERE slug = 'computer-vision'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A second opinion from a separate network trained on other images$$, false),
  (1, $$Fine detail about where things are, which shrinking removed$$, true),
  (2, $$A way to leave out the parts of the image that hold no object$$, false),
  (3, $$The correct labels, which the enlarging half needs in order to copy them$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'zero-shot-classification', 'medium',
         $$A model has learned to place images and their captions close together in one shared space. How can it sort photos into new classes without further training?$$,
         $$The class names act as captions, for example "a photo of a tram". Changing the set of classes only means changing the text.$$,
         'https://ar5iv.labs.arxiv.org/html/2103.00020#S3.SS1.SSS2',
         ARRAY['zero-shot', 'image-text-models']
  FROM topics WHERE slug = 'computer-vision'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Find the training photo that is most similar and repeat its full caption$$, false),
  (1, $$Group the photos into clusters and treat each cluster as one of the classes$$, false),
  (2, $$Embed a short text for each class and pick the one nearest to the photo$$, true),
  (3, $$Add a new output layer with one unit per class and random weights$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'background-shortcut-test', 'medium',
         $$A classifier learned "cow" from photos that nearly all show cows on grass. Which test best shows whether it relies on the grass?$$,
         $$In photos like the training ones, cow and grass come together, so either cue gives the right answer. Separating the two cues shows which one the model uses.$$,
         'https://ar5iv.labs.arxiv.org/html/2004.07780#S4.SS1',
         ARRAY['shortcut-learning', 'distribution-shift']
  FROM topics WHERE slug = 'computer-vision'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A larger set of new photos of cows on grass$$, false),
  (1, $$The training photos again, but with the labels hidden$$, false),
  (2, $$Photos of cows on grass, taken with a better camera$$, false),
  (3, $$Photos of cows on beaches and of grass without cows$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'nearer-points-shift-more', 'medium',
         $$Two identical cameras stand side by side and face the same way. How do their two pictures reveal which of two objects is nearer?$$,
         $$The shift between the two pictures is called disparity. It is inversely proportional to distance, so it is large for near objects and tiny for far ones.$$,
         'https://visionbook.mit.edu/3d_scene_understanding_stereo.html#triangulation',
         ARRAY['stereo', 'depth']
  FROM topics WHERE slug = 'computer-vision'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The nearer one changes position more from one picture to the other$$, true),
  (1, $$The nearer one is brighter in one picture than in the other$$, false),
  (2, $$The nearer one is always lower down in both of the pictures$$, false),
  (3, $$The nearer one appears at the same place in both pictures$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'aperture-problem', 'hard',
         $$You watch a long straight edge move behind a small round hole. The edge has no marks on it, and its ends are out of sight. What can you tell about its motion?$$,
         $$Sliding the edge along its own length changes nothing in view, so that part of the motion is invisible. This is the aperture problem, and seeing a corner or an end solves it.$$,
         'https://visionbook.mit.edu/optical_flow.html#the-aperture-problem',
         ARRAY['motion', 'aperture-problem']
  FROM topics WHERE slug = 'computer-vision'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Its full direction, but not its speed$$, false),
  (1, $$Only the part of it at right angles to the edge$$, true),
  (2, $$Only the part of it along the length of the edge$$, false),
  (3, $$Its full speed and direction, if the edge is sharp enough$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'image-motion-is-not-real-motion', 'hard',
         $$A perfectly round, matt ball of one even colour spins on the spot under a fixed lamp. What does a fixed camera record?$$,
         $$Each point that turns away is replaced by one that looks exactly the same. Motion measured from images is motion of brightness patterns, which need not match the motion of the objects.$$,
         'https://visionbook.mit.edu/optical_flow.html#when-optical-flow-and-motion-flow-are-not-the-same',
         ARRAY['optical-flow', 'motion']
  FROM topics WHERE slug = 'computer-vision'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Blur that gets stronger towards the edge of the ball$$, false),
  (1, $$A bright spot that travels round with the ball$$, false),
  (2, $$No change at all$$, true),
  (3, $$Shading that slides across the ball as it turns$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'downsampling-breaks-shift', 'hard',
         $$A convolutional network keeps only every second value in some of its layers. The input image moves by one pixel. Why might the network's answer change?$$,
         $$After a shift of one, the kept positions fall on values that were dropped before. Fine patterns can then look quite different to later layers, unless they are smoothed out first.$$,
         'https://ar5iv.labs.arxiv.org/html/1904.11486#S1',
         ARRAY['stride', 'equivariance']
  FROM topics WHERE slug = 'computer-vision'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The filters now have different weights$$, false),
  (1, $$The shift is doubled by every layer that it passes$$, false),
  (2, $$A different set of values is now kept by those layers$$, true),
  (3, $$Each layer now has fewer values in total$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'rebuilt-shape-has-no-true-size', 'hard',
         $$A camera with a known focal length moves around a statue. Software rebuilds the 3D shape of the statue from the pictures alone, and no real distance is known. What can it not work out?$$,
         $$A statue twice as big, seen from twice as far away, gives exactly the same pictures. So the pictures fix the shape but not the scale. One known length is enough to settle it.$$,
         'https://visionbook.mit.edu/multiview.html#reprojection-error',
         ARRAY['structure-from-motion', 'camera-geometry']
  FROM topics WHERE slug = 'computer-vision'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$How tall the statue really is$$, true),
  (1, $$Which parts of the statue stick out$$, false),
  (2, $$How its height compares with its width$$, false),
  (3, $$How far the camera turned between pictures$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'chosen-changes-decide-what-is-ignored', 'hard',
         $$Without labels, a model learns to give matching outputs for a photo and a copy with randomly changed colours, and different outputs for different photos. It is then used to tell ripe tomatoes from unripe ones. What is the likely problem?$$,
         $$Training to match two versions teaches the model to discard whatever differs between them. The choice of changes therefore decides which features survive.$$,
         'https://visionbook.mit.edu/representation_learning.html#sec-representation_learning-expt_designing_embeddings_with_contrastive_learning',
         ARRAY['self-supervised-learning', 'augmentation']
  FROM topics WHERE slug = 'computer-vision'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It cannot be used without labels$$, false),
  (1, $$It has learned to look only at colour$$, false),
  (2, $$It has learned to ignore the colour of things$$, true),
  (3, $$It has learned to ignore the shape of things$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'many-tiny-changes-add-up', 'hard',
         $$An attacker may change each pixel only by an amount too small to see. How can this still alter a classifier's score a great deal?$$,
         $$If each change is chosen to push the score the same way, thousands of tiny effects add up. Random noise of the same size pushes in both directions and mostly cancels out.$$,
         'https://ar5iv.labs.arxiv.org/html/1412.6572#S3',
         ARRAY['adversarial-examples', 'high-dimensions']
  FROM topics WHERE slug = 'computer-vision'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The network rounds the pixel values, which makes small changes larger$$, false),
  (1, $$The changes make the photo unlike any photo, so the score becomes random$$, false),
  (2, $$One pixel always matters so much that changing it is enough$$, false),
  (3, $$Many small pushes in a chosen direction add up over all the pixels$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'stricter-overlap-lowers-both', 'hard',
         $$A detector's boxes are scored again with one change. To count as correct, a box must now have an IoU of 0.75 with a real object, not 0.5. What can happen to precision and recall?$$,
         $$The numbers of boxes and real objects are unchanged, while the number of correct boxes can only fall or stay the same. This differs from raising the confidence threshold, which removes boxes.$$,
         'https://visionbook.mit.edu/object_recognition_v3.html#evaluation-1',
         ARRAY['precision-recall', 'iou']
  FROM topics WHERE slug = 'computer-vision'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Recall falls, but precision cannot change$$, false),
  (1, $$Each falls or stays the same$$, true),
  (2, $$Precision falls and recall rises$$, false),
  (3, $$Precision rises and recall falls$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'matching-colours-different-light', 'hard',
         $$Two fabrics look the same colour under a shop's lamps but clearly different in daylight. How is this possible?$$,
         $$The eye reduces a whole spectrum to three numbers, so different spectra can look the same. New light changes what each fabric reflects, and the three numbers may no longer agree.$$,
         'https://visionbook.mit.edu/color.html#color-metamerism',
         ARRAY['colour', 'lighting']
  FROM topics WHERE slug = 'computer-vision'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The fabrics reflect the same share of every wavelength of light$$, false),
  (1, $$The lamps give each fabric a new colour that fades in daylight$$, false),
  (2, $$Different mixes of wavelengths can give the same response in the eye$$, true),
  (3, $$Daylight has only one wavelength, so it shows the true colours$$, false)
) AS v(position, text, is_correct);
