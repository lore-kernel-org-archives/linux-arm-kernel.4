Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85D07606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 20:33:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A1Q80/VZ;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=O8glIC77
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hk1EcXDUIFroQ//V/LOiKrA6b4MU1oNio3mIL4NPS9w=; b=A1Q80/VZ390TjXEpxO5U7OKDx2
	We0mAbmxkTi9trMspqAoEfo/PXpA4xOazkTHxKXzdolaJeK8RTeWNHYpDscLdumAGrmlvktpeHmZh
	eHD0A4dAhUo6ecnpnB0N9yZ112eoFXpy4zBB8ZWk/37eYry/tEL3INlD+Hip312uRPtCyg9Gp7TW1
	nSFaCijRhEZz1c+FiiQ9X4HktoMfCc9rBOBngagzrssqWflSrfK1LURxyj8M6vId/9Jc2wfrsDhSv
	lNrIX/Z3G92f5rIZnNTbxHvV9rboiTTsoVdNtsS4JKLra75tXbidixtABTWRtI/qi97qmgaBwa3Le
	01ywaeqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhuvH-00000001HVK-1rRz;
	Sun, 27 Dec 2026 20:32:55 +0000
Received: from smtpout.efficios.com ([2607:5300:400:ed00::31e5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhuux-00000001HOc-2B0K
	for linux-arm-kernel@lists.infradead.org;
	Sun, 27 Dec 2026 20:32:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1798403550;
	bh=hk1EcXDUIFroQ//V/LOiKrA6b4MU1oNio3mIL4NPS9w=;
	h=From:To:Cc:Subject:Date:From;
	b=O8glIC775WZ3MwDGDUG0SIwGm3erVQpUqmdx54CdoelfkAg3nRMEsImQbv6e9Ju7C
	 R/vEOlAuAGfjQBYp47SvIxzqLF3oIbm3eNFTRDk0QJMqwm1kTORnNRQD5JgdghIetS
	 izCIf+U+qBPK2fP4fhWF9ksZoFMKho1mTmeVl0lHwG/Q4g+HmwG/bXsIA2K41r+yam
	 uQ2y6GNR9L+0Shhu/81Cfm/9R1yfJGPj26qV5rMThBGpz8b98Mptr8gmCqoq1OYCL8
	 DUxTYa+Oke5g4eUsW8qmUtdZTphkRccNv/2vGvWy0ffmsRdqn/bBsgCpxQ8taig+Z0
	 2LltEc12o7AWQ==
Received: from thinkos.internal.efficios.com (unknown [146.71.12.245])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jyB3d6Gpjzkb0;
	Sun, 27 Dec 2026 15:32:29 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alan Stern <stern@rowland.harvard.edu>,
	Andrea Parri <parri.andrea@gmail.com>,
	Will Deacon <will@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Boqun Feng <boqun@kernel.org>,
	Nicholas Piggin <npiggin@gmail.com>,
	David Howells <dhowells@redhat.com>,
	Jade Alglave <j.alglave@ucl.ac.uk>,
	Luc Maranget <luc.maranget@inria.fr>,
	lkmm@lists.linux.dev,
	Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	Helge Deller <deller@gmx.de>,
	linux-parisc@vger.kernel.org,
	linux-arch@vger.kernel.org,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	netdev@vger.kernel.org,
	Arnd Bergmann <arnd@arndb.de>,
	Christian Brauner <brauner@kernel.org>,
	Akira Yokosawa <akiyks@gmail.com>,
	Daniel Lustig <dlustig@nvidia.com>
Subject: [RFC PATCH 0/4] rcu: Order initialization before the stores after rcu_assign_pointer()
Date: Sun, 27 Dec 2026 15:32:22 -0500
Message-ID: <cover.1798403086.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_123235_631937_517758BA 
X-CRM114-Status: GOOD (  27.11  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On arm64 and parisc, the memory model allows an RCU reader to see an object
before its initialization. The reader would then follow an invalid pointer,
and could crash the kernel.

This needs an updater which does two steps in the same critical section:

- it publishes an object with rcu_assign_pointer(),
- it then stores a pointer to this object in another place, without
  rcu_assign_pointer().

rcu_assign_pointer() orders the initialization of the object before its own
store, but not before this later store. These updaters do the two steps:

- RCU lists, when an entry is added and the entry before it is then
  deleted: sctp, nf_tables, mac80211 and TCP congestion control.
- RCU lists which are also read backward. list_add_rcu() alone does both
  steps, for ->next and then for ->prev: the namespace tree.
- rbtrees, when the insertion does a rotation: xfrm and nexthop.

Only the list users in networking and most users of the rbtree were
checked. Other code can have the same problem.

The comment of RCU_INIT_POINTER() allows the second store without any
ordering. This was correct until v3.15, when rcu_assign_pointer() had a
write barrier. Commit 88c1863066cc ("rcu: Define rcu_assign_pointer() in
terms of smp_store_release()") replaced it with a store-release. The order
was lost on arm64 then, and on parisc in v5.9. This series gives it back,
and keeps the store-release. The other architectures did not lose it.

This was found by reading the code. The Linux kernel memory model (LKMM),
the arm64 model of herd7 and the PA-RISC 2.0 manual allow it. It was not
reproduced on hardware, and I know of no report.

The patches do the following:

- Patch 1 adds smp_wmb__before_release(). It is a write barrier on arm64
  and parisc, and is empty on the other architectures.
- Patch 2 adds it to the LKMM.
- Patch 3 uses it in rcu_assign_pointer(), with litmus tests.
- Patch 4 fixes the ->prev updates for the readers which walk a list
  backward.

The cost is one more "dmb ishst" on arm64, and one more "sync" on parisc,
for each rcu_assign_pointer() of a pointer which is not a constant NULL. In
an arm64 defconfig, without drivers/ and arch/, this adds about 1270
barriers. I did not measure the cost at run time.

Two other ways add fewer barriers on arm64. Neither covers the code which
has its own RCU lists and trees. This is why the fix is in
rcu_assign_pointer() for now. One of them could replace it later, once the
users are checked:

- Use the new barrier only in the RCU list and rbtree functions.
- Use a store-release in the RCU deletion functions. This needs no new
  barrier function. But it adds a barrier to each deletion on architectures
  which do not have the problem, such as riscv and powerpc. The rbtree
  would need its own fix, in the rotations.

The patches are marked for the stable kernels. Patches 1 and 2 are there
because patch 3 needs them.

Question for the reviewers: is the cost in rcu_assign_pointer() acceptable
on arm64 and parisc for now, or do you prefer one of the two other ways?

Request to the arm64 and parisc maintainers: could you please test this
series? It was not run on these architectures. These results would help:

- a build and a boot test,
- the cost of the new barrier, for a workload with many RCU updates,
- if you know it, whether your CPUs reorder a store-release and a later
  store in practice.

Testing: each patch was built on x86-64. The series adds no instruction
there. On arm64, the main directories were compiled, but no kernel was
linked. parisc was not built, and nothing was booted. The ordering was only
checked with herd7.

This series was developed with assistance from an LLM.

Based on v7.4.

Mathieu Desnoyers (4):
  locking/barriers: Introduce smp_wmb__before_release()
  tools/memory-model: Add smp_wmb__before_release()
  rcu: Order initialization before the stores after rcu_assign_pointer()
  rculist: Fix the ->prev updates for the readers of
    list_bidir_prev_rcu()

 Documentation/RCU/whatisRCU.rst               |  3 +-
 Documentation/litmus-tests/README             | 11 ++++++
 .../rcu/RCU-list-add+assign+del.litmus        | 38 +++++++++++++++++++
 .../rcu/RCU-list-add+release+del.litmus       | 38 +++++++++++++++++++
 .../rcu/RCU-rbtree-link+assign+rotate.litmus  | 35 +++++++++++++++++
 .../rcu/RCU-rbtree-link+release+rotate.litmus | 34 +++++++++++++++++
 Documentation/memory-barriers.txt             | 24 ++++++++++++
 arch/arm64/include/asm/barrier.h              |  3 ++
 arch/parisc/include/asm/barrier.h             |  6 +++
 include/asm-generic/barrier.h                 | 33 ++++++++++++++++
 include/linux/rculist.h                       | 13 +++++--
 include/linux/rcupdate.h                      | 10 ++++-
 scripts/checkpatch.pl                         |  1 +
 .../Documentation/explanation.txt             | 10 ++++-
 .../Documentation/herd-representation.txt     |  3 +-
 .../Documentation/litmus-tests.txt            |  7 ++--
 tools/memory-model/Documentation/ordering.txt |  5 ++-
 tools/memory-model/Documentation/recipes.txt  |  7 ++--
 tools/memory-model/linux-kernel.bell          |  1 +
 tools/memory-model/linux-kernel.cat           |  3 +-
 tools/memory-model/linux-kernel.def           |  3 +-
 21 files changed, 270 insertions(+), 18 deletions(-)
 create mode 100644 Documentation/litmus-tests/rcu/RCU-list-add+assign+del.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-list-add+release+del.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-rbtree-link+assign+rotate.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-rbtree-link+release+rotate.litmus


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.47.3


