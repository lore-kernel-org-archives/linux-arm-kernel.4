Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE957606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 20:02:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QGvdNdpD;
	dkim=pass (2048-bit key, unprotected) header.d=yahoo.pl header.i=@yahoo.pl header.a=rsa-sha256 header.s=s2048 header.b=qPlTyqhm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=yLcJ/VtYTzlWcWfuA4NIi8yC4/2heI3mdAfyTZmuI2E=; b=QGvdNdpDtehQKCj0WcpBncMZ7j
	EgJr7kfgmJYSpWs4f9CKn3TSBRFX/mepV6q5EdznmmK6Quo/Qf+YvVyKsTIo3ODu1gA+AMS17kGej
	cpFo1UYSshVSzQt9aZEPmPsuLEyY+wBaSLH/sNEGO6zssgN5cDwZPMCMD576P6ZoEc2PSsaZXAkVg
	RT1DmBC/lQfbCXQqXWzzz2x9Wnr2hBpzVpk9qHkksqdESPTBxtvVJaN3ML/OG49/iURlvBdRtDU2S
	zkMo6zm0Yet+bEJZ1fzN/ifAK+yQgNroLy0qqdgOb5Dw8P4BYlelepVmIrTROMYkP6dtIUjbaCc0e
	dVI2iTpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXl5n-00000002RBj-33TW;
	Sun, 29 Nov 2026 20:01:47 +0000
Received: from sonic-euwe1-0017.asd.mail.yahoo.com ([34.2.82.16] helo=sonic.asd.mail.yahoo.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXl5j-00000002RAP-3ezq
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 20:01:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.pl; s=s2048; t=1795982500; bh=yLcJ/VtYTzlWcWfuA4NIi8yC4/2heI3mdAfyTZmuI2E=; h=From:To:Cc:Subject:Date:Content-Type:References:From:Subject:Reply-To:Content-Type; b=qPlTyqhmFZfhMN26NL1tMK7CGd7o/n7tucJi/NBHRyLEr+Xk1jGGStfeSLeDTeyBC0k0gqT2WZnqcgQDcH2uNut6KdAlZRFdRD//SjS17kJqq0+BRikEL+XuyzYc1IUJv9J+nWcexbc6Jbh37uC7uRUy7H6DaGbuAl6SGPbtN46o5NKyWJ4+QtqU5uaNjroUIOTwYbA9NB5oXzF4d43eDyS/83y1TEj/mGAE6VwIv91WmpMDuaiEQFpGZFvmTMISx4lOntLI48ODpeYbEMppKgjhxVL88Iqp7G2By7snK0oFuZ22/DzYvdPoKqbtkBJL3dGH4VWfC+CJUk489U/6Sw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1795982500; bh=WWxlnZ+cFbl6cdYamTeJxyqXZL2bNLPeRc3BpwFWsbK=; h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=dVk1D/avqutCcwvUqO0BJpYavWgvJBSJnU7ksmpS5bMUNgxZG8jYMAC+LocWjfMVPd196YnBeVLrsTNKCS+6q6uw9GNiuuNZxi87ZSLo1XRCwCafp8ZwzZmsyTcWoYUhFsDYm9xkCG4R++9DVqnLMZVZhxrDeSz9RKy9VElYX8nzvnmcr9n6cUBhWYEVQ4qOBeSrCoihVU5o7htaUD2pLNkYKlNYuMp/0Pc/UFhTK6/nb/JRXhRrhrg0ShZ9z8MLaaB14LXHR9AuvOf3VaMXC/pebQeb2iiv4Q5r89ixetNLQQjU0Ha0BD1UKUUb8/Cd8UgEussIjfzg7AIB8YO86w==
X-YMail-OSG: RUDhfU8VM1lCCkADFisOYrY5p6zLv5s_ok6miTTAV6W50Z5CebUND7IUfyToGml
 EqPXlqdeHD6ZxNhkyCx36e.zmVIsImGxeFX5awUoJ7EqbURK47GZPesQyVGX5ZRbRhfS5wR3G1gC
 MhDI_5kqJPUrqaifHCfd.gBMplJ3NXwDEtnXGgKuabDeoIULre.So5y4rC68UL58E37PKNdAbGmR
 HtcPY5aT2RUsfmxNMOxgBpBOLLErSQr3m83qjiLm1S0y_osOGE88_QNyMC..mOHM..SV4.ZoPnQG
 BBNCy4oEJkE3HEz_iWKt3KzYksdyTRX0q9iP.4WO90q2fiyQz9fDCINlS9x2slrv2RrN1Me.RqU.
 4wAkevvbDul7BXWqhpIUYAKADkDFZQIfHYpHgjgLurfPcsse7Q8KVJCo8bVrjC2.cApXUofi.Vq5
 HOcSdye3VdKwo2gRdk1.VsmAx5IibfijAkiNTcsNCoyW6XMJB33_mHCU3M9CLch9ZOPdQyS.Cxk5
 fnt_5LlUKY3g0rcrYgvPNU9oPr.QQ2QOKTIne7hKaB20frWs7a4MyDhearVHCkCWsyHWop2UPWxQ
 8Hj0Mkgl17i2iiqbpryhlpq6u7YIvD9EBFbd4m7nsNUxjCg2T5xUzf6iWCj7zLsB8.ft8ChQ6IW8
 VhD8oqlESQQTiPLlYRYJ3hAEJlnCGQmmqakwibaJPKkYUYck40_Qk_cXoupjDcFgwzessQdC_jQv
 qzVus6F3AvN5uKPlU6vxsvq6e9cIe_Y546yvLGb6ACgRKVQQfvi4xKhewEdi.XXMql9QXPmIV7hf
 14shwFI.JQJHae3pemlZu1FCmbB0eCkQzjUHK2S_yUHNi0ZpTgpHiLlEL38K00i1S9Rw5jwEcgcG
 xFx6YE1nmZWXvTs4nHcH9R5ooAa6VsQIgRtjJwMW.pFq4zQ.IACVlPkJExHt202Gdqxdq4L_qy53
 tYS5LMvUSFdcyMnJDpxVSEho0d19JNpsj_j3MxtzmdaiUdGGU8nKP.M22WTix.zWQh7n3Fae422C
 _Y8UvHYLftw3lU.W5hbUS65scZ7Fd.RboQTVF.fzlv.ifhu.xPMUqltIcKLl39QLd5ethoSN9LVh
 iCHldFrN6_INxP224t75kVFdhfeLSRpFCrszER76fKEsCRvHD76x2Vi6JHLAiXtfoW.aqaVa5lYV
 jgs18izW1VTPv0_Q2FlVpmtQMm4wNElWNr7aPgBAdQC0PbG4GTEn2BEZqhS6aV.GTnygKKsBYYtr
 wCfFb806lVZ9aZSHlSCFfbrs4x4eIHnABpHmwd6gIENIX5dXYCSKqqZefvRYJlwDxDzQAaKf4.ZB
 A8Ou0cT3njuga4e_F6ZKh2yRiLCsjDOVL_FK.UAli3YK9sdr2IQoYdm4PIvQVZfXgW97rtT5oqFQ
 O0oKjE9cyTp4cd__9eOfF4rc_A_tO6M2zOdEgUNVZYORBqc9fCyGc_NpjLaQzbK1QpYxvbVegVWE
 fukME06QE_nzf0LAzxrf9KNpkallbrqrbCGfUXrQ_qYUBKEPc5ccC8qbuKWRT9jSfgeEFo588qvD
 fsJN0jyRhWiM7NyY3evsov_x64bx3jCDhqDrX6Ic0C781bjKO8v77WIBoZvGl_eDM_stoYsDIqZ6
 EWAOUl3STzS09vKmExCbxSNONh420jeIWDI3qeR1dukVFdIpZuEr5WdAv4__5XHkfxNjfWdgfvfe
 Y66dGy4fRTGHNM_Y2KySCzU24iEOYXvkQB0gFb6wJzhqEKPjhwXZek.WjOTrun_SV8j2AoI69WxV
 bJcfFvvejO6gngoG0xbV_zbpPdZ4NAz_5f7c4Ir4qm.N30T8z1zX57bS6C7mClqmJLOGrKkuv.uo
 J0fkJj3hP.ZrmGmaM4IPEx3ExoZ7C_J1UZp6TFDDJb3clC2k08JzoWpylr0iWQlz.gHfVlVseH2F
 .Uh1FIvtz3bV6s.Vyvfb3O2laV8rC_bBC8Yp8Bp18S7haht62CVXLFiorVJ9qMxrT5fljszeX9hY
 oHBojpBB.SVc1ZGm84sIwTmMb
X-Sonic-MF: <tomasz.unger@yahoo.pl>
X-Sonic-ID: f025eba1-d768-48c9-944e-32963ef72ad9
Received: from sonic.gate.mail.ne1.yahoo.com by mail-asdoutdeli-p-cin-euwe1-prod-sonicconsumer-svc-104 with HTTP; Sun, 29 Nov 2026 20:01:40 +0000
Received: from dip104.lsn.ir2.yahoo.com ([87.248.99.113])
          by hello (SMTP) with SMTP ID 92e09f55373eb3575b7719518ac34135;
          Sun, 29 Nov 2026 20:01:37 +0000 (UTC)
From: tomasz.unger@yahoo.pl
To: Vinod Koul <vkoul@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Tomasz Unger <tomasz.unger@yahoo.pl>,
	Frank Li <Frank.Li@kernel.org>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Ray Jui <rjui@broadcom.com>,
	Scott Branden <sbranden@broadcom.com>,
	dmaengine@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 0/2] dmaengine: bcm2835-dma: Fix OF DMA controller lifetime
Date: Sun, 29 Nov 2026 21:01:33 +0100
Message-ID: <20261129-bcm2835-dma-of-dma-free-v3-0-cdb1c9a32b55@yahoo.pl>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261115-bcm2835-dma-of-dma-free-ef85776c0914
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795982479; l=2067; i=tomasz.unger@yahoo.pl; s=20260311; h=from:subject:message-id; bh=e3XG/clSFC00m7oQbB4aS7KZItx+HL56T4n3RZI9HgY=; b=Gx63EzAWGOc1N66nqAsQEcZ8E/wKYqufoLF0YazjLm7P9FS2ejEwwJK6QYgdY+JSCGZmo/wQt THIhfhDPu0XB8cYiPUdmZ27NMW6vg8ihaUkfFV1I7uhC9A00/fwZxPq
X-Developer-Key: i=tomasz.unger@yahoo.pl; a=ed25519; pk=EPPsO91uz/0J2cTQ6ol+dgxYaieEc9dKSXWUb51n46c=
Content-Transfer-Encoding: 8bit
References: <20261129-bcm2835-dma-of-dma-free-v3-0-cdb1c9a32b55.ref@yahoo.pl>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_120144_063473_8A3937F0 
X-CRM114-Status: GOOD (  10.72  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tomasz Unger <tomasz.unger@yahoo.pl>

Patch 1 is the minimal fix from v1: free the OF DMA controller in
remove and on the probe error path. It is unchanged and meant for
stable.

Patch 2 converts the driver to devres as suggested by Frank Li in the
v1 review. The OF controller is now registered last, after the DMA
device, and freed first, which also closes the window in probe where
a channel could be requested from a device that was not registered
yet. It uses devm_of_dma_controller_register(), so it is not meant
for stable.

Verified on a Raspberry Pi 4 Model B: unbinding vc4 and the DMA
controller and binding vc4 again oopses without the series. With
patch 1 alone and with the whole series, binding vc4 is deferred while
the controller is unbound, and HDMI audio gets its DMA channels back
once it is bound again. The remove path and a forced probe failure
were also run under KASAN in QEMU raspi4b, again with patch 1 alone
and with the whole series: slab-use-after-free in find_candidate()
without the series, no report with it.

An AI coding assistant (Claude) helped find the bug and draft the fixes.

Signed-off-by: Tomasz Unger <tomasz.unger@yahoo.pl>
---
Changes in v3:
- Drop the Assisted-by tags (Frank Li)
- Patch 2: shorten the commit message and use dev_err_probe() (Frank Li)
- Patch 1 code unchanged
- Link to v2: https://patch.msgid.link/20261119-bcm2835-dma-of-dma-free-v2-0-ebde4846d206@yahoo.pl

Changes in v2:
- Add patch 2: devres conversion (Frank Li)
- Patch 1 unchanged
- Link to v1: https://patch.msgid.link/20261115-bcm2835-dma-of-dma-free-v1-1-d539234bfec5@yahoo.pl

---
Tomasz Unger (2):
      dmaengine: bcm2835-dma: Add missing of_dma_controller_free()
      dmaengine: bcm2835-dma: Convert to managed resources

 drivers/dma/bcm2835-dma.c | 77 ++++++++++++++++++++++-------------------------
 1 file changed, 36 insertions(+), 41 deletions(-)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261115-bcm2835-dma-of-dma-free-ef85776c0914

Best regards,
--  
Tomasz Unger <tomasz.unger@yahoo.pl>


