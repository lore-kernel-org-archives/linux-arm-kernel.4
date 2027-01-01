Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01DEE606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 06:09:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=luMwsYIH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PqPvDhkC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=fjTBN4P1QLz+FruD7T0u2xbUjP07lEEUjdE0F0JjjzY=; b=luMwsYIHakhgdgThZl2PI+kkGE
	PKOH6OOAFIRq+6Lxsg5I6Ge8qmjZyRPnFQV0olQF3EQigpuPRMzUriWaCjV4hOXha6cWUEvsdUSl7
	dM3eVeL487oAIYcAz2Blf7rGZEqzx+zXe7mzEPE/j+AeGzTEm4lzsGjDoejmX7wnACUhZFHBJbSIe
	kZwomTchaXUzOJV+tI0G9SQsQYt9s2q6o2G7HOO8eIXFRrs9aXzcya6zvi6yK5Q/UuAHxZ+wHxXnL
	oAnmhb69/MoNoXRpb4380DPDdz2SVwBaRMHTETFdXDOYCdDfpCZQCRHRDXi/vR7KPaE15YB7byoWG
	i/Pb7+EA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjVpP-00000000ubY-3cT4;
	Fri, 01 Jan 2027 06:09:27 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjVpO-00000000ubE-0v7r
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 06:09:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 96F7B40885;
	Fri,  1 Jan 2027 06:09:25 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798783765;
	b=EeGb+sVdhvlu7New6VK2YzJTI12qFSz0LVs6Xsh34VM/GKzBbVucREEBt3/Ce5UQ/rDU
	 U9QLQZYchn9i7dcitdPTe6Ndisr0z0iLSJngsNVhbXB5N/GOIl3pVOV5FMAiFYQSDbDQ6
	 aZ03RqPyeqBgvONywBlK6Q62pDGMpTMgJUUrLJiTZuhbV4cIozVTnm2Untsz5hrkst4i6
	 HiJ9I5H0pBdlEUH8qhJS4ydTuXqpiNF14Ho+A7N2DqsoYqDGfEuEMJKPM04MwWnj7ssL5
	 eCQ90XTG4oc7QEbMsFg3e6WBqFS6Bd1K8+YxZBzBEBbLVxRE8tjCGA24NPXgGUUEeQg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798783765;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=fjTBN4P1QLz+FruD7T0u2xbUjP07lEEUjdE0F0JjjzY=;
	b=tLjNEm2QetO3qVOxnHMieekAh1MUL2H39mN498kV8NxNywK15qvDXpLWbUxOR72PaMjn
	 UBruX3MWTXQo5m6GKBRko2SE2WhQ9i/qmdxLfCMMoX3/YVtJorEM0nD2Q3MKbp5OL5SV3
	 T0AfL9IyWEKUFiT2UleTeCglQAbvVTWRMBdBnAtoG/3Cp6fK/kPt04Tmxh7uUo00IpcKg
	 Z4VuMbgeKZOD66cmm3Ip5VjPYqNgU0IQE7oJ/QHgKx177B7hztNGFUFKnlowpQbWQQ6FU
	 MViW3e9JggD2xmlZqbLm7fGr5sxpALXadT0SDj/wG9JQVpsOCvODsgivKGkBljV+I7A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0830C1F000C4;
	Fri,  1 Jan 2027 06:09:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798783765;
	bh=fjTBN4P1QLz+FruD7T0u2xbUjP07lEEUjdE0F0JjjzY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=PqPvDhkCfDJsq8++LDE5SOeHrKlXU3p3u1e7BuWSn0NltX4qYtdnt3A8cqRlQ5kjA
	 X67qNubWS9XcGKQCMmj3tXmJcKxhg75TmV0mggOnTa0CBWd1LJUniByH/xFRuwZkI1
	 71Zo9CApCSUgeIkOSNKLZSiq7NraupUi8b/myixnc5VkgqfoudFsa+7dyoPDLICTI7
	 YFjZxCdksdRC/4kA6re2x27eRIKg9CipaKQIcXlp0CqDBieo/lP+022OnvS/+AICYh
	 f98sfyMEJKZ8byiLtQ3kiPfSWsvL3+MgIiixjo4iCD0teEzQcVL5WsstVwoHJBJLiI
	 mukiFIUF3Xzrg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5EC9D54FDE;
	Fri,  1 Jan 2027 06:09:24 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Subject: [PATCH v3 0/2] Input: stmpe-keypad - fix out-of-bounds keymap
 accesses
Date: Fri, 01 Jan 2027 14:09:23 +0800
Message-Id: <20270101-stmpe-keypad-keymap-v3-0-62ca78e3e65d@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIABNDN2sC/33Oyw6CMBAF0F8xXTumDE9d+R/GRR8DVC2QFomE8
 O9S3GhCXDW3uXNyJ+bJGfLstJuYo8F40zZLiPc7pmrRVARGL5khxyxCPILvbUdwp7ETOjxWdIB
 FTjxNeJyjYstl56g0r1W9XD/ZP+WNVB+o0JDCE0gnGlWHry00VEK1Nr5v3bguHKJA/h8zRBBBr
 lWcygxlgdm5ssI8Dqq1LIwZ8MuI+baBwCErS60SnSdc/xjzPL8BgW249jcBAAA=
X-Change-ID: 20261229-stmpe-keypad-keymap-287e0540372c
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-stm32@st-md-mailman.stormreply.com, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Maoyi Xie <maoyixie.tju@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798783763; l=1317;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=B1sgzBxvDagGDx/CV/xGv4y8dTREDTxGdx4SQ985lgU=;
 b=r7/1eS6ZTwV5BOSDXYHdftKVrtZqfkVCcBCBdV39zNBypyBM4b3bkoaMqfO6al7zELVNcmMqD
 6sykSVkdmtiBI5Nnf0dzK0P7itmE46Iwry6OMGHYvDdISCtril8G3TI
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: maoyixie.tju@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The keymap of this driver has room for 8 rows, but STMPE2401 and
STMPE2403 support 12. Patch 1 sizes the keymap for 12 rows and rejects
a matrix larger than the chip supports. The code of patch 2 is
unchanged from v1. With patch 1 it ignores only rows 12 to 14.

Patch 2 fixes a bug found with a CodeQL-based static analysis tool that
we are developing. Each case was reproduced in a userspace harness
under AddressSanitizer. Not tested on hardware. Compile-tested with
W=1.

I used an LLM to help write the harness and these patches.

Changes in v3, from the Sashiko review of v2:
- Patch 1 checks the matrix size against the limits of the variant
  instead of 12x8. STMPE1601 supports 8 rows.

v2: https://lore.kernel.org/all/20261230-stmpe-keypad-keymap-v2-0-6ffdc4d740d6@gmail.com/
v1: https://lore.kernel.org/all/20261229-stmpe-keypad-keymap-v1-1-7dc35b62b826@gmail.com/
---
Maoyi Xie (2):
      Input: stmpe-keypad - size the keymap for 12 rows
      Input: stmpe-keypad - ignore key data outside the keymap

 drivers/input/keyboard/stmpe-keypad.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)
---
base-commit: 295899b6fd1b6aac9399e15c3b5d8265c9282389
change-id: 20261229-stmpe-keypad-keymap-287e0540372c

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>



