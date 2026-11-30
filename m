Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BD64606A320
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 09:45:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fTaWpYdL;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=Yit0N5jE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:To:From:Reply-To:Cc:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=2mJSFCBjXLxYjJzS511O2Fy80LU81gVYWbyUVrYTMCA=; b=fTaWpYdLi6v6jKJrzbLRCb4KRS
	KEtHD5zIi0Dv6hPrlC6G+LuZLfCYWTPKWdixqPkw1RXc1gSl3W1VoqxD2hFsNUQ2lN+KPvQGn44uj
	uTl/8PLnZgjkFJteUdQ8D/726Dz6oTQUcu3fmUNwLB3dym3ceV/hpXnOkHNjhP3MV3h5ZCg+7YVGU
	hP+5DHlL9tVAYCD6pdbf87Ptgva8lnLf8vIVY28ePwHGgrMtjx3NqbOm0/GQn2+rVIbgAAZYh1IG9
	83PQYdc4lUGkMlwzfBa7a29sZpsEP/oVfMkEjkJ7GobD8c4k01K1C9GeUMso7S9o9UF85jayw4EWw
	qA+GbxIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxwu-00000003y5G-1ZBI;
	Mon, 30 Nov 2026 09:45:28 +0000
Received: from linux.microsoft.com ([13.77.154.182])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxwp-00000003y2W-2F8X
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 09:45:26 +0000
Received: from linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net (linux.microsoft.com [13.77.154.182])
	by linux.microsoft.com (Postfix) with ESMTPSA id AB45320B7166;
	Mon, 30 Nov 2026 01:45:13 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com AB45320B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796031913;
	bh=2mJSFCBjXLxYjJzS511O2Fy80LU81gVYWbyUVrYTMCA=;
	h=From:To:Subject:Date:From;
	b=Yit0N5jEYCaxRlMaceJRYXxNCP6lJwN8K8vPp1lXOWnpmD77Q4S8BVqlprN5HgPJg
	 oFxOrRBzn1dLt1qbo99CP9h7Dr8KH/SanHmzz80/44sOoIUQiBIztx+YUHFyX3jEXK
	 8n4cGHEBuR9Xf3u1yC6pzJBPlavtvEGTgL0grRxg=
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
To: ptsm@linux.microsoft.com,
	jassisinghbrar@gmail.com,
	michal.simek@amd.com,
	tanmay.shah@amd.com,
	saeed.nowshadi@amd.com,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	ssengar@linux.microsoft.com,
	tgopinath@linux.microsoft.com,
	srivatsa@csail.mit.edu,
	tejas.patel@xilinx.com,
	rajan.vaja@xilinx.com,
	abhyuday.godhasara@xilinx.com,
	gregkh@linuxfoundation.org
Subject: [PATCH v2 0/2] Fix CPU hotplug state cleanup in Xilinx drivers
Date: Mon, 30 Nov 2026 01:45:11 -0800
Message-ID: <20261130094513.2454356-1-ptsm@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_014523_603420_B941154F 
X-CRM114-Status: UNSURE (   6.68  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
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

Both the ZynqMP IPI mailbox driver and the Xilinx event manager driver
pass CPUHP_AP_ONLINE_DYN to cpuhp_remove_state() instead of the
dynamically allocated state returned by cpuhp_setup_state(), and ignore
cpuhp_setup_state() failures.

This series stores the allocated CPU hotplug state for cleanup and
propagates hotplug registration failures during probe in both drivers.

Changes in v2: address v1 review comments.

Link to v1: https://lore.kernel.org/lkml/20261103062051.676519-1-ptsm@linux.microsoft.com/

Prasanna Kumar T S M (2):
  mailbox: zynqmp-ipi: Fix CPU hotplug state cleanup
  soc: xilinx: Fix event manager CPU hotplug state cleanup

 drivers/mailbox/zynqmp-ipi-mailbox.c    | 29 +++++++++++++++++++++--------
 drivers/soc/xilinx/xlnx_event_manager.c | 15 +++++++++++----
 2 files changed, 32 insertions(+), 12 deletions(-)

