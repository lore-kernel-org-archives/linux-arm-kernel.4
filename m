Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A5BD606A320
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 15:30:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z/MiDuJe;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zb6QRQIo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=vvTmyJBU2pixP14HOIVdJXYGDx3crkX+efpi3OyqVmw=; b=Z/MiDuJeoItN/VfyWiOKlVW3b0
	xAwFZlkdDkIg8/idz4jjs3BIcTsKIZKp4YrqvuA/jgZ0DCCeJsP3n+rFObfE6jm8EjLITj3PkqQh/
	jxI1ekU/5u5gxh5xZLbTsH02/MhlYNSDDRRuBXxFifT/qWASOBsLsGumvOf4PhHkEdccU57oC/1J0
	/Ejrq5fNEWqxPuhMY3lp1OzwnDjD3+avT+bBMCoAwcfA/sIWxlOL+v8RsOt7gEpw9QXFSk8yJ1ulj
	Hgppkfs5n7CRiZBOZ+OHDJlA7v4803ZFbyRTXCf8TwSbYGPkv4hEVw0xwpKraGwNmrAlXlRictfXX
	5gzofheQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhqCK-00000000sTr-1mFk;
	Sun, 27 Dec 2026 15:30:12 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhqC1-00000000sLJ-19RM;
	Sun, 27 Dec 2026 15:29:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1779E60D74;
	Sun, 27 Dec 2026 15:29:52 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798385391;
	b=2LDR265o9eTS4o/3+jw0xbl4edFHGr9klMKDSMqQVyY7DH605psxR8INsE2zCNpEs9xD
	 U1GsYqDeYflOsz0cppHusyet949ADx8wPPkPp9616JOf3RnDEjK/ZqSehcEyl66pZcYw0
	 hw7lSzbT4URYU1XfVEP3JXvoVVxPqDgyYVtjm9a+5jZikucOz08cQSCSKAh0935k9ZgmC
	 bxjjzts0rTHSqJkZP+M66GMl0ZGVaQxR5cZX8u2SWGbOoChHEqspyFm5hk/2ARQQqzCbX
	 N54ANIVUNJS5pJF4mdruqfePcp5rAgWpXmytMvA1sGSO1xerkhJjEDxY6ug0xSQEGxA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798385391;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=vvTmyJBU2pixP14HOIVdJXYGDx3crkX+efpi3OyqVmw=;
	b=u0Wjpe4An6Qq8Hay8XFSkPcrE5T+G1JjVBmiXMQ4SJe08faA8tAqp5c3LCiX+WNa0zjG
	 HW+fxCKs7u38J0JEThJpe9JhwC4YFldfoF9PRf+DTk2Zen4rvPqmwfjUrrwHRS00Zdlg7
	 nTf5Pcg8ryWaa5rDckDH2SBTVXmKTkMkkffpEXsfof0n32cNa/Q2IR6fB3IpPpjzbs50k
	 Fn1KElbGposgoEENe3ZmMbPstWp5lmD8edlxm//HhyAZeL85pPxWg9FGFTpZ0FJM3vvW5
	 JNv3g/OSpQW2d9VH6rKH63YIroJUhZch7DaNsPesqatqtu+TGAZHrsarFHOLb0QT6qg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0D4B51F000DA;
	Sun, 27 Dec 2026 15:29:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798385391;
	bh=vvTmyJBU2pixP14HOIVdJXYGDx3crkX+efpi3OyqVmw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Zb6QRQIoLUFv/NlVjQDi2iVkqFU/xngujB6u1qFQ5Vjhbi8BpTA2z+9rvSABxrST2
	 vvIKjz0nqIefwHKppy/fEbb5rO0zl3DY/uamEtmJUuXgVb3D84tIlBCQ54w4lsEtwj
	 SqPHOeP0j/HDF9KJVdpRym+0RqKZiIirVIge2tPQAXlm2QEj+mIP51BLVSgphQrsZs
	 pD0NRrUYKig7+sJVIvObRNg9gu582RL1UXYeJ2oBEJstPILVKKdBSbQrPr+A0Wc3ch
	 Di9u1FQVE/nKiz4kKiU/qjpgc16HA76H/IZnWovVspemJsGe/OgJrAO0mlisBAfiRx
	 0ElRJTMXYuFCQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8EC2D58105;
	Sun, 27 Dec 2026 15:29:50 +0000 (UTC)
From: Brad Fitzpatrick via B4 Relay <devnull+brad.danga.com@kernel.org>
Subject: [PATCH 0/2] drm/rockchip: vop2 endpoint ids and NanoPi R3S HDMI
Date: Sun, 27 Dec 2026 15:29:50 +0000
Message-Id: <20261227-bradfitz-vop2-endpoint-interface-id-v1-0-e8f250e11f17@danga.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAO4uMWsC/yWNywrCMBBFf6XM2oFmsKb4K+Iij4mOiyQksYil/
 95UF3dx4HLOCpWLcIXrsELhRaqk2EGdBnBPEx+M4jsDjXRRRBptMT5I++KSMiFHn5PEhn1cgnH
 HH0c1nz3ZWU9aQzflwkE+v8rt/uf6ti927VDDtu0fm9mShwAAAA==
X-Change-ID: 20261227-bradfitz-vop2-endpoint-interface-id-0184d2b87577
To: devicetree@vger.kernel.org, Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org
Cc: Shawn Lin <shawn.lin@rock-chips.com>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 Shawn Lin <shawn.lin@rock-chips.com>, Brad Fitzpatrick <brad@danga.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798385390; l=1265;
 i=brad@danga.com; s=20261011; h=from:subject:message-id;
 bh=bUbgwuxJj1C9n/2N+OwGJXgWq5oiIA6yEbng5FGv0cY=;
 b=yANmMjeTtujm1bfdZp2bqkN6OpgmO1+OwmFjOFMwkWDUncOKMGx64v3oTPgv0DxBAC9R342tl
 L6FX4sntfPJBZqIplNz5BBrwmMuO7psSxtj51i1b+dJ1NkOc7UGEu2B
X-Developer-Key: i=brad@danga.com; a=ed25519;
 pk=RL25YdOUenVJzQaiZDrw/Aqu9ZEwUQBon30yMHGsIKY=
X-Endpoint-Received: by B4 Relay for brad@danga.com/20261011 with
 auth_id=2018
X-Original-From: Brad Fitzpatrick <brad@danga.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: brad@danga.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two related pieces from bringing up HDMI on a NanoPi R3S (RK3566),
whose board dts ships the port disabled with no endpoints.

Patch 1 makes the vop2 binding require the output interface id on
video port endpoints, so an accidentally miswritten zero reg fails
dtbs_check at build time. (Which is what bit me while trying to write
an overlay until I wrote patch 2 in the series, leading to mysterious
port mux timeouts that look like a VOP2 timing bug.)

Patch 2 wires the R3S's HDMI output. My little SBC's HDMI video and
audio work on my TV now, both running current Linux master (after the
7.5 merge window opened, and on 6.18 with the in-tree dts)

Signed-off-by: Brad Fitzpatrick <brad@danga.com>
---
Brad Fitzpatrick (2):
      dt-bindings: display: vop2: require the output interface id in port endpoints
      arm64: dts: rockchip: enable HDMI on rk3566-nanopi-r3s

 .../bindings/display/rockchip/rockchip-vop2.yaml   | 18 +++++++++
 arch/arm64/boot/dts/rockchip/rk3566-nanopi-r3s.dts | 44 ++++++++++++++++++++++
 2 files changed, 62 insertions(+)
---
base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
change-id: 20261227-bradfitz-vop2-endpoint-interface-id-0184d2b87577

Best regards,
--  
Brad Fitzpatrick <brad@danga.com>



