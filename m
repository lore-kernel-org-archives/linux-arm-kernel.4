Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D270606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 10:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Uws59Ax4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tyd4ORyE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ZUmqWEWHExz15k/zn+pN093JeUh8pWP9f4QMXklC5mE=; b=Uws59Ax4K1KuRDN2GUHLpfKJzr
	inHQu5bhQFsaj4NZ95dODoRaq9tO4KCalZRqknRIP7HmAAeJq5a6arNY0D1tTtTSIT8YCFKIeUzOs
	Migp6bSjf+IwNrlPQNvMldWjrsc4Ag4Zu0c/IOEt3ae04iID+BTvmB8RE3dtOclU++mJfT/6i8Tyo
	ORtt/l5DRvLYnvv3SoInQLVKOvRBFyMqUHFJEkxsINflfrfq1yqeBh/mDBSpmVTb/rtb7L0AgCAgE
	4u38mDmpLzVOS3CsH+S26KbjI+kAhUd8UvaWfIB46VVWmkB7vFYP60E0H7GkyhvdKPtE96Ub9HFKM
	e9TnPvlQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYL8W-00000007Osa-1T0t;
	Tue, 01 Dec 2026 10:31:00 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYL8S-00000007Oqe-0450;
	Tue, 01 Dec 2026 10:30:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 25F2B61B63;
	Tue,  1 Dec 2026 10:30:55 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796121054;
	b=KVh11F++FQrXd6sG81+hVXrhd8vPAlftVYvLRIBFQXluGMRCFDzkVHgZ99Ct/5Y17R6H
	 Y4QuELjp1J9q1d/flrbxjSUd3Gc3NyR7F9QDzUtSkhIbXA/xZ7baA4ATC15Hk2zP8+/F5
	 YNAh4a3JaoKPMajG6Kz21QhGTUIloLFNjAD3V4gi4I5wR1Z/iu8TP7nslEcjLXo0AMai9
	 3oQBV9/SXMOdK0QdBGCEdQN3pqM94wIkw5VtBWrcSlTMgVRWo/mzUTsgRXef5oa3AwLmS
	 /ZS7NYE+QzGeBsnxzGo5HoqEiJwGtFOMwgziJJyMj4v7rY1rUVkIohqTW8gATEOYKlw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796121054;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ZUmqWEWHExz15k/zn+pN093JeUh8pWP9f4QMXklC5mE=;
	b=EQUAdQBmp/83nNoePmF1vLOXF0QYJ5i/d5QZNRhNor5n1kn3viCfjY7ncw8B/c3+DE4u
	 ERlCVHXspYjfoKXhRh8SDs2BWKBZpx3kpuNMCtQi1ca7LCOI2mifsklrUUp7PBe+B/6XR
	 m5KrN2GwkDNCNfEd0gCLOzOHEI7nmZQLKJ8TDRO2pcMuaJ4wQEKmHzZgb27ZJyz7oa/Y6
	 jYHdfkKoQc02xq3ipw6gThe/WxVvGDIOweouwXjWfcAicgZwFrrZB8QNHGznIt6gf6PMR
	 9dq7KQnYtsP6T4it4lhZzJ8yNtz0BDZ5R1Snn9FBLDt60hHmX9ReOf/2Ow/ZJ3rz6tQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3F71E1F000C1;
	Tue,  1 Dec 2026 10:30:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796121054;
	bh=ZUmqWEWHExz15k/zn+pN093JeUh8pWP9f4QMXklC5mE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Tyd4ORyEex3kgdnx0787/lMSuhYiVvuMtn7A7Tx4/ybS68fjR9VbmBfxWs34sQHZk
	 WWf3YGhJaHvWjq3Cz4vhMZf1EtRQ5McKTCKWetZu+SPY9w84WiiiLjcD2urmE4twlO
	 Q9h93l2rEH2TArNYkqW+8lcIiaqes7r3anpGu7Z56Fy01bJtwUIMf6zMvozWtZ3sgy
	 rBYxgHuDZ3IEjbuAQdOn5+cEfJduj4KZnflYd8hZA0NKzSDM1AqgsIQjmhBIJpUW9h
	 uYUFeJ8Jr/ktmY1RmfBuManlIU2IIGYsR0YsfquXAi59Buagsr5WVe8tw6UE+lYa77
	 /vjd8cEPYye6A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B09074ED12;
	Tue,  1 Dec 2026 10:30:53 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] media: rkvdec: Stop VDPU381 and VDPU383 cores on
 timeout
Date: Tue, 01 Dec 2026 10:30:52 +0000
Message-Id: <20261201-rkvdec-wdt-stop-v2-0-0f2662ea15e8@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WOzQ6CMBCEX4Xs2RpboFJOvofhAMuqq/JjW1BDe
 HcLevM4ycw33wSOLJODPJrA0siOuzYEtYkAL2V7JsF1yKB2SkspE2FvY00onrUXzne9QBNnyuw
 TaRAhrHpLJ36txGPxzW6oroR+wfwalh5DuPLfGlSlI4Fd07DPI5OizEylNJ0qWAgXDkf2vSqOc
 h38bNI/m1GKnUgN6WyPGlHHh3NT8n0b4FDM8/wB1t6jZfAAAAA=
X-Change-ID: 20261114-rkvdec-wdt-stop-c938297419cc
To: Detlev Casanova <detlev.casanova@collabora.com>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Alex Kazinsky <a.kazinsky@ideco.ru>, stable@vger.kernel.org, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796121053; l=1634;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=i9Jga/KjsEHl2xk3IuKmZW71mzHMuQWBJgHQvlPePHM=;
 b=NolT3K9ViWWpWwbRIbdSqHK8gTUMg7UimIpD3ULG+XwLL7PbgQFhs/k4jt+8jtSqqJSDbr+mN
 mY6L8w8ff6GCyWS7WijosC543zeXMGc1i9oiicmSWqcpcdrIj+cPv3/
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: aiyengar1990@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The rkvdec watchdog writes an RK3399 register on VDPU381 and VDPU383,
so a timed-out core keeps running after its IOMMU and power domain are
suspended. On RK3588 this corrupts memory and panics.

1/2 fixes VDPU381 and is board-tested. 2/2 fixes VDPU383 and is
compile-tested only.

For stable this needs commit 7b9b0b62d7ca ("media: rkvdec: Handle
interrupts without a current context") first.

Tested on an Orange Pi 5 (RK3588S) with KASAN, my pending
rockchip-iommu fixes [1] and the watchdog cut to a few ms: unpatched
panics within 8 s; patched, 5955 timeouts with no KASAN, IOMMU or WARN
report, fluster H.264/H.265 unchanged.

Developed with Claude (Anthropic), which wrote the code and the commit
messages. I reviewed every change.

[1] https://patch.msgid.link/20261110-iommu-rockchip-faults-v1-0-b1dda574dbb8@gmail.com

---
Changes in v2:
- Rebased on media next; prerequisite merged.
- Link to v1: https://patch.msgid.link/20261115-rkvdec-wdt-stop-v1-0-59e687c6cc63@gmail.com

---
Arun Iyengar (2):
      media: rkvdec: Stop the VDPU381 core on timeout
      media: rkvdec: Stop the VDPU383 core on timeout

 .../platform/rockchip/rkvdec/rkvdec-vdpu381-regs.h |  4 ++
 .../platform/rockchip/rkvdec/rkvdec-vdpu383-regs.h |  4 ++
 drivers/media/platform/rockchip/rkvdec/rkvdec.c    | 82 +++++++++++++++++++++-
 drivers/media/platform/rockchip/rkvdec/rkvdec.h    |  3 +
 4 files changed, 92 insertions(+), 1 deletion(-)
---
base-commit: 95c189b26efb07257888ccf9d873a5c366aafbc6
change-id: 20261114-rkvdec-wdt-stop-c938297419cc

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>



