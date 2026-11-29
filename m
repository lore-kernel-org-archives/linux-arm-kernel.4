Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFBD4606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 18:27:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EwSae0jO;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=oGQ6tNdR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Date:Subject:Cc:To:From:Message-ID:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=MYJNEwxy8+gxjQP9cGEoozSoOd9e2JGxiISGMgKNQto=; b=EwSae0jOatXAuBmIdypqXT5G0i
	G7TI6SQgEwgnj3RuLwSfzhbuYjUznE1imTD38TdbP7a4P/a9KMoVYWHoYNrRRWLeUPHFAphHJ6Dtr
	mMqqcrdxci51YGk1MRMGZ0dRTGW40iMsfu6r8YRsxz6mglvcXkj4eNTGLN2hkTLDC/q9qmKFDB2EX
	Kqw1szsmuIMX9nvx48d8pRytVZPbfIm8LSgvIwmzbTMt3ZTtStlfeyzyWU4c4NBSXbYPzoBgPoZri
	nrQ5Fw2D8A4NZFpRY4SUIjBjPbZ9eV1WThj8fRTBG9Lt0vwdSwv6r2XH7WDl/PFC5P8u/dgq4dEFe
	sa07kcAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXivC-00000002JwD-0dI2;
	Sun, 29 Nov 2026 17:42:42 +0000
Received: from xmbghk7.mail.qq.com ([43.163.128.55])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXiv8-00000002Jvg-1YUT
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 17:42:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795974156; bh=MYJNEwxy8+gxjQP9cGEoozSoOd9e2JGxiISGMgKNQto=;
	h=From:To:Cc:Subject:Date;
	b=oGQ6tNdRgauOOgtu/Fc6fbw20QaZOXEsunwMincLSw+i3jL4D+N/Qanavd3i63NbL
	 Y2LahOeTz9KiGHn9cRdW9gm/6cEPH0KSwtiZ5wFTs41r12O1esJefsdbb/B6TW5pwi
	 5diH6PgjLNxXjG7wSNPCeiRBbKtBKREP1DmXTqm8=
Received: from AllGood.lan ([125.70.184.188])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id AA0A8E93; Mon, 30 Nov 2026 01:42:32 +0800
X-QQ-mid: xmsmtpt1795974152tpk7do9ki
Message-ID: <tencent_DD0D5C43E6880672BA8E753F24E7EB37CD06@qq.com>
X-QQ-XMAILINFO: OVFdYp27KdlJZKoFYD/RhIwQCeSypCk4DtDT6JDo5ChCq8MzGGEgeN5Zh84A+A
	 k3qVtedNyL+u/dK/NesxcG8jIZ9lIVIjoOKtX3rvoGRQwl/6EOytH3OnbgyM0OC06fVpU70GbVP6
	 6EfA8szevzKWnXwAMX0FFJ5yFQdzKdsfX3f09MP1gAGcCrcfPKgps/qkFDJS8fq5/4BNqtf6sX0A
	 eKWc9ZQbkdAC4T/F85amNOqzhwMC+3KIGAz793Z7JRJ63JPq18heD3nAI6BMPlMF6A9XBEUWZj2R
	 TdcO/oAO+2Rl6BtKxXkbi7RhYcpyEK/kHZO/cU/Yp7p65kFgiEqTiOFvF7crACB2Ceh4tXEs8zEp
	 aqGBA1kiQF/T5cOwuchF2Mxwfa8Va22UsYh0VscFDcbuNzkQCFOrEABhE3Yq4hAkH80PCnrH+gib
	 TXLZaV+IfaOtvQOAoSfYa5j1yK/nOZRkeMentjoR7z/rO936Ctvo9Jk29Ur4XDtIKf0M72Eyra3p
	 Aqd9q42ANROFYh16ibNbS+o+HExVcECeA14Qku7Ugn0vXB5AZH0xXzu/ZPekEhhaXirSodaIvDU+
	 6nfdH0w74W+S2WO24nMv6sFw5W8zGw8mF7Bp47WiYPZMV8Tat7bEkzvOFcEaLjpBPc/31SOIGbfG
	 WJP0t4cvRIyjHXOmmieGtFLRMbfz2gVoxhQfU3aiTJ5B2foj12IYYmK2GqCZyUBDmziz0wRRESSB
	 fpsOOaeIE4ovg0y29CPpBwK7xRWfpPqCcz5kjvYwnTrecMZlaeIj7pAmy3lQXYT4lUQ26cwoD89l
	 dzvNnFiOfD22PsvkRqBig04oLhGK5yiRBbL3Jmk4WflV0hnUhIhYIh8T9Zw3/uB8cIjQPZXE3xdz
	 MY5KpWQ4T+gWyRgZ6RPtQsfU6LV9F19se1B8gZk21nw9HNFOLYOQapGrDGXj4IRed3GatvYATZmZ
	 3D/M0NEKiW+2QiOHKYWD4JDlcdKk3k+jArJrnZUcbp04IlKmZbNHq9NiGt+yxgI84W58IkAV2/vV
	 t8Ca3cKz48dQ0ncVJ069KKfGl3whkafw8nsk9oQn8fB/Bz/5DbLpMs7SgRRpGr+/10SFc8mEnFJf
	 mC6HjB
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-QQ-USESPAMBG: true
From: Lin Huiyi <xinghui79@qq.com>
To: hugues.fruchet@foss.st.com,
	alain.volmat@foss.st.com
Cc: mchehab@kernel.org,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	linux-media@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Lin Huiyi <xinghui79@qq.com>
Subject: [PATCH] media: stm32: dcmipp: pixelproc: Fix width limit for downsize block
Date: Mon, 30 Nov 2026 01:42:27 +0800
X-OQ-MSGID: <20261129174227.829052-1-xinghui79@qq.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_094238_903976_1591F98F 
X-CRM114-Status: GOOD (  10.07  )
X-Spam-Score: -1.8 (-)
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

The pixelproc subdev advertises a maximum width of
DCMIPP_FRAME_MAX_WIDTH (4096), but the downsize block target size
register DCMIPP_PxDSSZR stores the width in a 12-bit field
(GENMASK(11,0)) which can hold at most 4095. Composing a full
4096-pixel wide stream therefore writes 4096 into the register,
setting bit 12 outside of the HSIZE field and leaving the field
itself at 0.

Clamp the pixelproc width to the largest value the field can
represent (4095).

Fixes: 239cf9e5fda1 ("media: stm32: dcmipp: pixelproc: addition of dcmipp-pixelproc subdev")
Signed-off-by: Lin Huiyi <xinghui79@qq.com>
---
 .../platform/st/stm32/stm32-dcmipp/dcmipp-pixelproc.c     | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-pixelproc.c b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-pixelproc.c
index 7d8e5f0863..779c898793 100644
--- a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-pixelproc.c
+++ b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-pixelproc.c
@@ -455,8 +455,14 @@ dcmipp_pixelproc_adjust_fmt(struct dcmipp_pixelproc_device *pixelproc,
 	if (!vpix)
 		fmt->code = PIXELPROC_MEDIA_BUS_FMT_DEFAULT;
 
+	/*
+	 * The downsize target size register DCMIPP_PxDSSZR stores the
+	 * output width in a 12-bit field which can not hold
+	 * DCMIPP_FRAME_MAX_WIDTH, clamp the width to the largest value
+	 * the field can represent.
+	 */
 	fmt->width = clamp_t(u32, fmt->width, DCMIPP_FRAME_MIN_WIDTH,
-			     DCMIPP_FRAME_MAX_WIDTH);
+			     DCMIPP_PxDSSZR_HSIZE_MASK);
 	fmt->height = clamp_t(u32, fmt->height, DCMIPP_FRAME_MIN_HEIGHT,
 			      DCMIPP_FRAME_MAX_HEIGHT);
 
-- 
2.56.1


