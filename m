Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF63E606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 02:44:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZF/kpa0q;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dGRtfZ4D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=WibwSsAR19dQqD6NrqlCcursYaC/or/XZ2wgLJHoy0U=; b=ZF/kpa0qbMo4qXFmeiJ+abKakZ
	v3xy7yiF7IiuVBl/fqA+zgfnBKRh0oPbqEDgqurVTnPImXUtye90US1Ekn0KV/tSBOJb/bQhP8Olz
	cSFIfgoI2PDFRl+MylFckQqeY1dVpBtOO4krPtGWsMa3cN/i5/WdP1W0DeMF4hpU+hOItLSQud7Jp
	sWFzTwugL7hgXvhSth3AsZ7p/H4ZKl/xUaZoF5VjwrjGRv2HWWozR6Z0iukF5sdtFCgOMn3rWIVnZ
	cIH6y+Kwi48L71qkj3JgEsW8q+pKdf2M6mmG+/Iu68FtahqbUwIgFnDbKVm0JGM8rO36JI6r3xGGt
	WNS6G9DQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi0j2-00000001TWs-1y4e;
	Mon, 28 Dec 2026 02:44:40 +0000
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi0iz-00000001TWJ-2K3E
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 02:44:38 +0000
Received: by mail-pg1-x534.google.com with SMTP id 41be03b00d2f7-ce48c455f41so166952a12.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 18:44:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798425876; x=1799030676; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WibwSsAR19dQqD6NrqlCcursYaC/or/XZ2wgLJHoy0U=;
        b=dGRtfZ4DAgJ/IvXnLA53RY7bnpAc2PX6nTyNVn/cU9KhyKFyz7LXJv8DCM49B7zT04
         qxXzAXL4i6b0Y1Us6vIQDhy6ErPlwtvBUNaCCCrsZPpt5KWcnMYhZlI6Q8IVeOAc6FX1
         VcpKcRMk/Zw24FOtZdd2iwcvIrW4kAypAnAobUvAN88FfqsXyep3eBVS+drC02iUyrPT
         51x7nPzBXgOBO9FY8hKymxzE23Xyum459zXZLI1yJonQvg0CSgxRLrWa1tGL7KPaB8FX
         E9SSdVCPHMLb6DJiROUXLbmJWARwsopkZCv+BfV2FdvE2JM79wXvn9a2XzQSf0bAwR7t
         bozw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798425876; x=1799030676;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WibwSsAR19dQqD6NrqlCcursYaC/or/XZ2wgLJHoy0U=;
        b=rq3WXpvdQ/9YnWc0fW9mSDFC+zrIQTxWS0MKOOSi+ilyfdyCIwrGUpiHBgqxG6OP3i
         /cjLabhtGeDe6HdDicGZhvrdJO+7Z7Orqu5yUVNvFlKnc45w6hyN2xZc18bEQltMsHCT
         KyXnJt4faiz2NO7LNxb5Xkivp+JaJk3vjTgiNt3JPXbsJJ/KN2B8toBzLp6sPBAh4YPk
         UVfoRd1/reEzxE3TdchK7L3j8zaDKQJ+danaNANDjJw+rFIk5HRGtxN5NG8MynnQtcFx
         E8YLyRIqWBQcWpx0SGFXWlHtmuGxdCma8hMrOAHnyk6X0HO3az2O9gSjQjXBzLfplIkc
         YbQQ==
X-Gm-Message-State: AB4q+uEq+4lPTvejKa2g16An1V8nJhcpYmEe4Cf6fuiHAzxS3c/rvFiW
	egZOEsrK7YJ2GTe4evFLXb0VVRg/HS1XmwbxGFL6ewxwSYf6ttfKtPLCi8BdLA==
X-Gm-Gg: AZFdTZfkLTzt0pRvQpWUG3CaU7ArnVkSnBl6MMGJav6ws9harExRAarjrGBOL0kkBVx
	lgGpymV5PoFsBC592q2hSc2Tapz0MbolusKUzgGWMC1NzNjCwUTIL4i0THZK2bXoD69VlDiF9py
	80pT7UVRyqgFPIWGXpfIQ4xq+nyezD5tT/cgdCmzDFkrAbmmv043+hPAfQBbHK5Gj2wHS1ohgRs
	VCruayGMl3Uy0kzV1gRNogWK1hbhXnc4QMCRrBB+Y6EHB0YeiGehebj0MDwkmDmlUIbUTvDp2TD
	O9DMouGjBKwctnUeAXrh9irybuHZvtFsAKELvwoT6i/0Ez6wzahKXZCcld5A7/I6jAR9nRYgRRA
	4cZHBT1/6qyUwQA1ax8C0IRpgrq20RZmrmipZxsegQjDx2f1Xg1J17HpjzT4koB7CFS+wA0bAOt
	uKwjgMplRiBNSkpji6u4wl9YExJGZeRUxECVodJwr6omASfY4DuN/CoRZlhcO+8X26y5agLdCOn
	0025gS242djApT5CIGKsscrLfMLi55+0CiSfSMD0oxxm49NfSGc1nif5KGxJ3r+FJfP5ptt2I61
	kYeySOafrW70L8u0R1H7tdcmWHj6oMGFSfdQOdmFdYzDp4jKWmdnGR8sEO601Cn4MK6OMzeqVLz
	2RNXsPmN5JNYA6t0sh6EXXk9G/un/BIJiu0Xs2RKjcexBFFb2gdTVdVq7o0tEUaY8SXRzUO5xzK
	RGkC4OTcqFxzqLa5VjB7QG6qO7qeefCdwOfy3KivoISvms/1lBVplwz8CZmOU=
X-Received: by 2002:a05:6300:218d:b0:42e:5291:126a with SMTP id adf61e73a8af0-430e05cff87mr18089859637.65.1798425876161;
        Sun, 27 Dec 2026 18:44:36 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e35])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce476c7079bsm3303225a12.2.2026.12.27.18.44.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 18:44:35 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Russell King <linux@armlinux.org.uk>,
	Tony Lindgren <tony@atomide.com>,
	John Bonesio <bones@secretlab.ca>,
	Grant Likely <grant.likely@secretlab.ca>,
	Nicolas Pitre <nico@fluxnic.net>
Cc: linux-arm-kernel@lists.infradead.org
Subject: [PATCH] ARM: decompressor: do not use a stale appended DTB after relocation
Date: Sun, 27 Dec 2026 18:44:11 -0800
Message-ID: <20261228024411.589861-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_184437_618266_2E773310 
X-CRM114-Status: GOOD (  19.28  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The decompressor looks for an appended DTB at _edata. If it has to move
itself out of the way of the decompressed kernel, it starts over and
looks again at the new location. The copy ends at _edata, rounded up to
32 bytes. If the size is already a multiple of 32, the word after _edata
is not copied and the second check reads whatever was in RAM.

With kexec, this can be the DTB of the previous kernel. If that was the
same zImage with an appended DTB, its decompressor moved the DTB to
exactly this address. The new kernel then ignores the DTB and the command
line it was given.

Copy the word after _edata as well, so that the second check gives the
same result as the first.

Found with kexec on a Linksys WRT3200ACM, where U-Boot boots a zImage
with an appended DTB. Booting the same zImage with kexec and a modified
DTB used the old DTB in two of two attempts. With only this instruction
changed in the zImage, the new kernel gets the right DTB.

Fixes: e2a6a3aafa98 ("ARM: zImage: Allow the appending of a device tree binary")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 arch/arm/boot/compressed/head.S | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/arch/arm/boot/compressed/head.S b/arch/arm/boot/compressed/head.S
index b19acb11c943..bab3167c8c46 100644
--- a/arch/arm/boot/compressed/head.S
+++ b/arch/arm/boot/compressed/head.S
@@ -495,8 +495,13 @@ dtb_check_done:
 1:
 #endif
 
+		/*
+		 * Copy the word after _edata as well. We look for an appended
+		 * DTB again after the relocation, and must not find a stale one
+		 * that a previous kernel left at the destination.
+		 */
 		sub	r9, r6, r5		@ size to copy
-		add	r9, r9, #31		@ rounded up to a multiple
+		add	r9, r9, #4 + 31		@ rounded up to a multiple
 		bic	r9, r9, #31		@ ... of 32 bytes
 		add	r6, r9, r5
 		add	r9, r9, r10
-- 
2.98.0


