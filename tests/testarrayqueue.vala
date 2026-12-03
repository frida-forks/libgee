/* arrayqueue.vala
 *
 * Copyright (C) 2012  Maciej Piechotka
 *
 * This library is free software; you can redistribute it and/or
 * modify it under the terms of the GNU Lesser General Public
 * License as published by the Free Software Foundation; either
 * version 2.1 of the License, or (at your option) any later version.

 * This library is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
 * Lesser General Public License for more details.

 * You should have received a copy of the GNU Lesser General Public
 * License along with this library; if not, write to the Free Software
 * Foundation, Inc., 51 Franklin Street, Fifth Floor, Boston, MA 02110-1301  USA
 *
 * Author:
 * 	Maciej Piechotka <uzytkownik2@gmail.com>
 */

using Gee;

public class ArrayQueueTests : DequeTests {
	public ArrayQueueTests () {
		base ("ArrayQueue");
		add_test ("[ArrayQueue] remove after wrap-around", test_remove_after_wrap_around);
	}

	public void test_remove_after_wrap_around () {
		for (int start = 0; start < 12; start++) {
			for (int count = 1; count < 12; count++) {
				for (int victim = 0; victim < count; victim++) {
					var queue = new ArrayQueue<string> ();
					for (int i = 0; i < start; i++) {
						queue.offer_tail ("filler");
						queue.poll_head ();
					}

					for (int i = 0; i < count; i++)
						queue.offer_tail (i.to_string ());

					assert (queue.remove (victim.to_string ()));
					assert (queue.size == count - 1);

					for (int i = 0; i < count; i++) {
						if (i == victim)
							continue;
						assert (queue.poll_head () == i.to_string ());
					}
					assert (queue.is_empty);
				}
			}
		}
	}

	public override void set_up () {
		test_collection = new ArrayQueue<string> ();
	}

	public override void tear_down () {
		test_collection = null;
	}
}

