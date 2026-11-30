Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1275606A320
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 08:28:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J23WzbFG;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Z+/geffx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Date:Subject:Cc:To:From:Message-ID:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=TQPI+yKymHn9FyIaVv3FUlhyas8mILHi38T69KgUA7s=; b=J23WzbFGy9IycpcPmz+J9p8EB6
	zB6DhCelpu6UQEmrY3n/8GcxWGGrdhf0leEVl6FIoF1S+jJjug7f1uQMf8Q6q2/9beShcRYwAMgzq
	N47FbNMyD+SprvSofmSno5EtvmVHbBgxP3pLg2Tua3ws+DYZ52E/O7gzDruKlaLjMmm1icjf+mjO4
	unnWaNmcQxGoeGP93jygWcK6ePx5mJA/yyzjI6ufx5QbybPbintVJI0PT3+yHBe2ASJ6p4KC8kyRT
	PmWrn/cLI6S32QBqmEqGROgUaLxAUZuytIXVq+ycfaghu7tOm062ifGiO0twcAUfEczq2/nSvTWjV
	wZTwMNLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwkf-00000003l5G-0hjZ;
	Mon, 30 Nov 2026 08:28:45 +0000
Received: from xmbghk7.mail.qq.com ([43.163.128.47])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwkb-00000003l3g-2hxN;
	Mon, 30 Nov 2026 08:28:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796027317; bh=TQPI+yKymHn9FyIaVv3FUlhyas8mILHi38T69KgUA7s=;
	h=From:To:Cc:Subject:Date;
	b=Z+/geffxcV7fWQN73SDOeRr6Wa0EPQKAIffDHtjaphINNtIrOg033AsLZFyJYkmkH
	 jAnrzRCDiZ0SLcYcEFe7iInFTAlxHjgWKMX6a+LW5C8a1q74crOiY20Gej3IIXkLo5
	 9+oa5U/ntChYzdSj+iq6vJh8cZfxixoOBSDr9x4w=
Received: from AllGood.lan ([125.70.184.188])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id 722B6CB5; Mon, 30 Nov 2026 16:28:34 +0800
X-QQ-mid: xmsmtpt1796027314t4133bj7i
Message-ID: <tencent_686D20895E59693EE0103399340AD321AC09@qq.com>
X-QQ-XMAILINFO: MRMtjO3A6C9X630ofaYHS5+D9/jRpeazYUlnlXpuaPkoSybiqLyr0rZPaHRmwL
	 5EdjztG44UKcrJMdGzOaZpeD7z+mkI2nAeq9LXcmrHuY9anR1qxBNh0mjETMjnq5ElwkYxXeL0f5
	 UitEZ21QKOU/nUtsPVH1DOsgYD1xD6/Z/YK4BGeiUx4czt51LjyilBoZb8/7u5xBnJub8uwI1/3N
	 PeQ+kwziBhvWNPh1TCZM2xONYiceIyn5NokCBwR4dyzTfra49pIMZwFAq2mbu1bCgxwnxicNIvgh
	 k+NSsKcxcL9Qv0LU1AszN1N+EWc2lEonOX4hxQ7gqsrdk4aV+TmwPPQs4k8JwSk4tJwDPO29JnCd
	 rpWWEgpLNN2gld/ytBiyrK54dmuzs+G1AFeXrHlBGgb+YVmfnMvAG/avVO1shIqiBz1BFV5+S84r
	 tMSx/5qJ7reJgpNUE55nG8WO+s3ix8A6QGoH4wa8HwJxF9Iu5MUoGY6GjlX5SQmnEBSr/hPRKfHB
	 fSCoaFs5ElYPmlYnCH8594lr0ccijs5XCBxJnCijKYGTyx6/z5PRk04WVlvbmJHV/PIPyOX9Aqf9
	 XXsWQtlSCG6ENN3+9tAc/35uOrmV9yTOPVfLJhCVyngLnpOWn2rRdgXuTaZPciRaBAEBrxuv0MV2
	 /f4z4l/xVIS+kL4b8U9bcWNC7Fhohf1AG9/rO0gfmOkmgbg2iJon/QforUs0fOf/4cOkZ8I2jyIb
	 n2NT5l3yjMQ8cIhWtHC7tzD/0Cnp/gaJO0dBqsw/xlJJHP1ro1LPdkNTLio8dWp1KPWtgglLPO5H
	 XyGf5O8kg9z4t2dKOZTZC5LRYKQlZy0RlJ+I0zsBIC0bl6v8V58TStM0yCsQmSmFNhqJvEJWvFpt
	 Aj5RHxzsDdKDrkhJEwb32VSOo/NMdiHLMNj8AtlSn2w3fVtGlAUwsYYiD2j60/RlvgDymHGXGvju
	 h3Gl/drVSD6xNR5L1z1CaGPx3kuKuK+OHm78Hpw+qXAGf0rV23VEL0PEyk2wpIWtx5VVmBSVz4lj
	 mk1RxwLA9r72HwbKopNnSE1jbq0C/QB42u4QiO7rKqzFuWKhjwtIXAXII+zLg3vnVZY0Wjsw==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Lin Huiyi <xinghui79@qq.com>
To: detlev.casanova@collabora.com,
	ezequiel@vanguardiasur.com.ar
Cc: mchehab@kernel.org,
	heiko@sntech.de,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Lin Huiyi <xinghui79@qq.com>
Subject: [PATCH] media: rkvdec: vdpu383: Fix off-by-one in DPB POC setup
Date: Mon, 30 Nov 2026 16:28:31 +0800
X-OQ-MSGID: <20261130082831.122935-1-xinghui79@qq.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_002842_014232_8D57A4E6 
X-CRM114-Status: GOOD (  12.38  )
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

The REF_PIC_POC() and REF_IS_VALID() bitwriter fields only describe 15
entries (i: 0-14), with RESERVED3/RESERVED4 occupying the position a
16th entry would take. The reference address loop in the same function
already uses ARRAY_SIZE(dpb) - 1 for exactly this reason.

Commit 4ae45bf4663e ("media: rkvdec: vdpu383: Drop bitfields for the
bitwriter") replaced the hand-written 15 assignments with a loop over
the full 16-element dpb array. With 16 active DPB entries, the extra
iteration writes the 16th POC and valid flag into the reserved fields,
which the old code left zeroed.

Limit the loop to 15 entries to match the field definitions and the
hardware's reference address programming.

Fixes: 4ae45bf4663e ("media: rkvdec: vdpu383: Drop bitfields for the bitwriter")
Signed-off-by: Lin Huiyi <xinghui79@qq.com>
---
 drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-hevc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-hevc.c b/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-hevc.c
index 3462d995d4..6a8ea5b193 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-hevc.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-hevc.c
@@ -313,7 +313,7 @@ static void assemble_hw_pps(struct rkvdec_ctx *ctx,
 	// Setup POC information
 	rkvdec_set_bw_field(hw_ps->info, CURRENT_POC, dec_params->pic_order_cnt_val);
 
-	for (i = 0; i < ARRAY_SIZE(dec_params->dpb); i++) {
+	for (i = 0; i < ARRAY_SIZE(dec_params->dpb) - 1; i++) {
 		rkvdec_set_bw_field(hw_ps->info, REF_IS_VALID(i),
 				    !!(dec_params->num_active_dpb_entries > i));
 		rkvdec_set_bw_field(hw_ps->info, REF_PIC_POC(i),
-- 
2.56.1


