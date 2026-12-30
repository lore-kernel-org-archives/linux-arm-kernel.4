Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0896E606A68F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 08:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=453/fyFq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C/9v0m3x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pPyR+q63T4u847vM0CWhgArWpDxwacSTbfOTxN86clU=; b=453/fyFqGJceh/HIWnftKjEPy7
	w7rUGBgJ1yyzwgPeLnkAz2oeJZLAy7OoTsoWeXKhImmFpvxSVrj0MfsAaCNfPEmGCw2JcAVaQgbvq
	4FuZnEofEfh4VzCUnD+mS0CPERQVLTYN08Qw+BtThoT+tzdAZKglp8Edl/7yV4n6FN5bD/M+YK+zJ
	QN6usVamot4uZn4sMUGxkIj9KxvA4Xh4PSfFHZdJihB0a2/QZw/HjvOjOP8PifucessXtKoP+RXW1
	K6oB8q5gGdJ65h2mdgLbbH/EYlYUEppPAPawCMA0dbys4QXKa4hHaiHW5aMOye9+RCg0gCts2TeI9
	zY1nNUtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xip99-00000005E0R-00TI;
	Wed, 30 Dec 2026 08:34:59 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xip96-00000005Dzu-3eor
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 08:34:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 77CFB44081;
	Wed, 30 Dec 2026 08:34:56 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798619696;
	b=uZ0BxGHm/CWcik7c6dpDcgD6Hq+7ySKrwg1ogKzcVi27hYaxGHRtw+ubm22dPCBTQ0Zk
	 YhC3wIG2xlTchmP0ZI4XJr/4wg5AE6D59K4vc2uUNauimt52FzTEULTRnoDEu+D15QAwg
	 Pf7V5bryHy0NsQV0BjSYFbh9ZytOdVPkOEo+p6/p+E46w6SJXkaa2dQPChG6sVGg7KxTP
	 +v/0mo2M+v82xckHvQgPFbMfLCuB06Q8xYPgWcURkvz1IUm6wHinoG7Hh7D+ij2WydyIl
	 XqqBpDeelKjkbi2lSujqIa142+Ddy0VUxZuNnC89YI6HQTD9WXqC8QIlOgPcm9aS0mA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798619696;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=pPyR+q63T4u847vM0CWhgArWpDxwacSTbfOTxN86clU=;
	b=gtwrpE8j1KGjx5TVlXPMQOXoIK5T/jZBqNI1+SVkA3TjlBZnF7tepoayCqTo793Cd5p4
	 CFUrD7uDDD0zS2Pr3T2mgb/UMXAeP8Hnng611GQfw6iH9v8DK8Ofr2lSy8wqMvOfpSu6R
	 QovZD59evcO+THn2NdK2nCItI/PcYb9mwNx2rbxJMnvGlctJXkbiwf3OgZZS5V8TUf/X3
	 v33S757C4T6zYS01EopxBQNAl7/mmhadKtSjEqxbXqFrgTd7hRUHcdlrAOPEDizechRE2
	 ZqmM5TiduUrFsBI31YnBntTonIu+D6GoeE/Av7/mc1v+PoHbmYRurvwFebTEsK+1Ygg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D0B9B1F000DB;
	Wed, 30 Dec 2026 08:34:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798619696;
	bh=pPyR+q63T4u847vM0CWhgArWpDxwacSTbfOTxN86clU=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=C/9v0m3xUvgiN2lsYA8hIzf0qQxjXEPHweD/uxyW7HmaYMwJykH+ciApBgu0Wwey5
	 rPOu/dlZFpbO/hwNE9XFzw/lEK0D0ZxAEj67BswwTNyRkK1itbRaTi32TqjO5YPUhc
	 pDLeMQZztqkyfmP2+q2pshQyFBcT7dzFJb1Pw6oatifenO/iF/QYvg7roMktgepGIR
	 qRKBzzZ4u+L2YNqpp/clLWsreiume12mXcxd8O/opaR+iVMlMeXPz+OApq+C/67Z/g
	 uq7bT6uLIY5Njbr0FlrYXAwBHUpHWcSrt7vqlEekauCpF7qqoFyjjy+rzKMGCMidd0
	 Y3+PUHWKHS6Sw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 31DCC58A47;
	Wed, 30 Dec 2026 08:34:55 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] Input: stmpe-keypad - fix out-of-bounds keymap
 accesses
Date: Wed, 30 Dec 2026 16:34:54 +0800
Message-Id: <20261230-stmpe-keypad-keymap-v2-0-6ffdc4d740d6@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAC7CNGsC/32Oyw6CMBBFf8XM2jF0kIeu/A/Doi0jVC00LRIJ4
 d+luDWuJndy7smdIbA3HOC8m8HzaILpuzXQfge6lV3DaOo1AyWUC6IThsE6xgdPTtbxWOmQyoK
 T7JikBWlYm87zzbw367X65vBSd9ZDVEVCycCovOx0G1+/pBGJaGvC0PtpWziKqPw/ZhQosKh1m
 qmcVEn5pbHSPA+6t1Aty/IB3tEoVPMAAAA=
X-Change-ID: 20261229-stmpe-keypad-keymap-287e0540372c
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 linux-arm-kernel@lists.infradead.org, Maoyi Xie <maoyixie.tju@gmail.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 linux-stm32@st-md-mailman.stormreply.com, linux-input@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798619694; l=1197;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=IXeXUe/DFEEONtvCIOGzJzQVYZTuqNdJXCeBsXqIJjg=;
 b=KFOa9c9AzAgv87/NlyQ5jDIGkikbecg1vnA8z50xhtram3Dx5W0I4lBL+wSQE9TqZq1TUGDBn
 Ck70pwrI0UtC8Ep30OPBHmObI3q7O5eGNgvShBWp0gnykjUp5a6o5+G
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The keymap of this driver has room for 8 rows, but STMPE2401 and
STMPE2403 support 12. Patch 1 sizes the keymap for 12 rows and rejects
a larger matrix. The code of patch 2 is unchanged from v1. With patch 1
it ignores only rows 12 to 14.

Patch 2 fixes a bug found with a CodeQL-based static analysis tool that
we are developing. Each case was reproduced in a userspace harness
under AddressSanitizer. Not tested on hardware. Compile-tested with
W=1.

I used an LLM to help write the harness and these patches.

Changes in v2, both from the Sashiko review:
- Patch 1 is new. v1 ignored the valid rows 8 to 11 of STMPE2401 and
  STMPE2403.
- Patch 2 has a Fixes tag.

v1: https://lore.kernel.org/all/20261229-stmpe-keypad-keymap-v1-1-7dc35b62b826@gmail.com/
---
Maoyi Xie (2):
      Input: stmpe-keypad - size the keymap for 12 rows
      Input: stmpe-keypad - ignore key data outside the keymap

 drivers/input/keyboard/stmpe-keypad.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)
---
base-commit: 295899b6fd1b6aac9399e15c3b5d8265c9282389
change-id: 20261229-stmpe-keypad-keymap-287e0540372c

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>



