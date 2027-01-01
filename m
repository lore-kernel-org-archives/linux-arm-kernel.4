Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3900C606A689
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 00:17:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LmEEv9CX;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uwKbcHZb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WUvFxva+Bf3w5tM7YmSpiM7cSOCPfbIIBIdMO7ld6SM=; b=LmEEv9CXRidca3
	I9cW7L3ApUJnSTQL/GSxlJECqexuB+EM1FVhNjiTUpHQLDZBpU86ohUiJQ5V2x6exa947KSBwA19T
	DIcyGTpRCbt9Tz8L/DB9Ypnkvxvx3dE3jMAUMUCZeIfjzOTVJN6SqWfMXf8J/T1vCG2fj5oJEOYDn
	fUjsc0hR4KqtvxEIMRd2i8qIJ6vfGMEnWjyl1Ey4B5EGIuVu4MZtB80aRfnsWTspETA6YXYcOVxqr
	RFwqWU7AEanq2bLb64bI+BTGwuAu6gdG/OhgkLSHng8U6pQhfMrhhwQLyiqMoArHAU42yRJAmMaDY
	ePUZqRJtVYA67O+AvRfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQKx-00000000jCA-3zIw;
	Fri, 01 Jan 2027 00:17:39 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQKh-00000000j1j-3HKV
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 00:17:25 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4f156d4b91cso3542761f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 16:17:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762642; x=1799367442; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WUvFxva+Bf3w5tM7YmSpiM7cSOCPfbIIBIdMO7ld6SM=;
        b=uwKbcHZbGNA0zohsXom32M3iO9TjKMKfLmLWlI7hAtTvHZnh2Wz02CxKLGOYcZLwbc
         DJcJ8lRnWh2+ZzNvoKmiCiCms5feNq/KDgoxPTLf3Jrze6k54IQPMSvifZaVO3Vp4Ie/
         MjB0XNYEQx88GlgCUtWNSLHU6stO9tZqwTSVdKIuGZ3M6y890ahwLG2QGSzeoytBGNp/
         IGtSolyJbtLt6uwzN1cstrTwTwLGly6lGgYKqyi48Uy22dliROtpmHdqd7g9w0kIdvYm
         O1gl7ymCVOWs1NLcxjx4+bM90MjtIon/Ie/PjTr96Ja1p3HXCvLBmpQ+jm4IJIFbO6uB
         +rAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762642; x=1799367442;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WUvFxva+Bf3w5tM7YmSpiM7cSOCPfbIIBIdMO7ld6SM=;
        b=FZcTNczUZwYC6pAmirafz3odwmOFPGuG+AiwV0XEBxA+f/yzq3KZohLVtqXUU6xzYP
         sS5ljo2eMygtmY582toI/IJP8iIphuOuMuAtOesmjxx3OH9x7kPwfXVE4U11IpGZkqZe
         IXXEuLITvPZohJcRBltFEoaMysRioRddX1DLkPEI0lcmF+iHf5Gn7tbxEidhBUDeeDns
         RGxcRImXNOvACLciSae/stSauV/o1P7N5Zj2dACsBENswHg0ny/+KlTBkCzfTEXyS1Ma
         6HIWTQqz9ZYgL2CZEjK+Gs2Uz79zN09sOUkgIrcJASGhASDTduDzU8pIXFRathLpwl6R
         5rZg==
X-Forwarded-Encrypted: i=1; AL+hErGWCu4HJdHYNjaz5vsRyaFzKh9YkwqUbr3qSKFEghIvxCNfBkZvYl7w0JEMpfWUgESWc1QNdxEJD9RJ0OEct0f3@lists.infradead.org
X-Gm-Message-State: AB4q+uGU07r2rgmDTTkgTfpd0oaaD3I5w3UMJibm+8lvCpTA7Vrj+zOs
	gvqUgTysgq5MvqOxtUSpk+uKFfOYesATCr+cZIFiOnBajDbFHXN3x4mJ
X-Gm-Gg: AZFdTZe4MrG6o/THm9BmploOT14Xrmkg0Wx4Lui6GSkfvZAMPQjf6R4rfW9uge/pJ9y
	e0mNp7NXPSJwJeybbU8MuGA5hOI6ePKN/IC0xW7gzkZtFNFrHyE8cMfhY3Bn6nQvhc+n/ST2p82
	kBTs6+ZmY1U9amouhldVz48qcYPo/N6HPmgHBm8uQPOrst/5OUlflf7vTHjQQN5q8ZuUDXcAoOu
	I9Y43e5aWrwTPXRDJki7/+9cuMPeT1lB0kEtvVg9mYGRw4WKkXp8yJOTdd1NtqptcC7TtVI/rL1
	IwlFT+vBhkFhMlD0QNTIZ/mPtnZCWNYNxzm6IJ8rErek9uBIpIeHpUdlwUl3Kg/aI9ml+I77/8B
	AInAX949sUp7q6rA32OZwyB1xQBctp7pMSpRmqhiScfpoYDSWTqeRtVQ9Doba8tcLju5Oj9lMwV
	39X5j618kAUNFgGQ22JquJ4/ljVb/Bsk2WCgFCkfJdWAqCeUwxljfSSbQ0bqUxDiCszyxEMGMSr
	YN9jYKpxLkiXyRjaCnTDWI3+QrxmtIjLwOKUAdk1Oj1bij7dfZFKPgpcy6WluFOkYb7QJMBWUAh
	Es9fquTMiJBylmGnDwcF6w/ApJb9T6aXsKUA91G8JreCdUjO3Gdt8zzY5d7E9K3MsQhvHPQkfHR
	4mIY=
X-Received: by 2002:a05:6000:184a:b0:4eb:ef33:8fec with SMTP id ffacd0b85a97d-4effe8c3a0amr51625477f8f.15.1798762641792;
        Thu, 31 Dec 2026 16:17:21 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm72202096f8f.25.2026.12.31.16.17.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:17:21 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:17:11 +0300
Subject: [PATCH 2/2] media: rkvdec: hevc: don't index the DPB with a
 missing reference
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-hevc-ref-idx-dpb-v1-2-4e0a5c5e8604@gmail.com>
References: <20270101-hevc-ref-idx-dpb-v1-0-4e0a5c5e8604@gmail.com>
In-Reply-To: <20270101-hevc-ref-idx-dpb-v1-0-4e0a5c5e8604@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Pengpeng Hou <pengpeng@iscas.ac.cn>, Maxime Ripard <mripard@kernel.org>, 
 Paul Kocialkowski <paulk@sys-base.io>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Detlev Casanova <detlev.casanova@collabora.com>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 linux-media@vger.kernel.org, linux-staging@lists.linux.dev, 
 linux-sunxi@lists.linux.dev, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762635; l=3027;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=7gRLesle9ovbJyX+iIds9CcYaxyUmIkplf2qQ/BuAuU=;
 b=wEtMSwonanbB+hfuHnnMQb3o3mBdsg9dc1JOyd0c5NV4JkpmlZUTQJlQBpXaNRpXAF+zIcAxV
 hBmTqNA3UegDj6cb5au/OTXJrMHixIFR/fi2mej5XrNaC6WtWqKA5LK
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_161723_846979_ED9EE968 
X-CRM114-Status: GOOD (  15.29  )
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

assemble_hw_rps() uses each active ref_idx_l0[] and ref_idx_l1[] entry
of the slice parameters to index the 16-entry dpb[] array of the decode
parameters. The entries are u8 and the core deliberately accepts
out-of-range values such as 0xff for missing references, so such an
entry makes the driver read up to about 4 KiB past the array, beyond
the control's allocation.

Only look up the DPB for indexes inside it, and treat other entries as
short-term references that do not affect the low-delay decision. The
index itself is still written to the RPS as before.

Fixes: 3595375c2301 ("media: rkvdec: Add HEVC backend")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
 .../media/platform/rockchip/rkvdec/rkvdec-hevc.c   | 38 +++++++++++++---------
 1 file changed, 23 insertions(+), 15 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc.c b/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc.c
index 88e90c438e..32eb6719f0 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc.c
@@ -338,26 +338,34 @@ static void assemble_sw_rps(struct rkvdec_ctx *ctx,
 		memset(hw_ps, 0, sizeof(*hw_ps));
 
 		for (i = 0; i < num_l0_refs; i++) {
-			const struct v4l2_hevc_dpb_entry dpb_l0 = dpb[sl_params->ref_idx_l0[i]];
-
-			WRITE_RPS(!!(dpb_l0.flags & V4L2_HEVC_DPB_ENTRY_LONG_TERM_REFERENCE),
-				  REF_PIC_LONG_TERM_L0(i));
-			WRITE_RPS(sl_params->ref_idx_l0[i], REF_PIC_IDX_L0(i));
-
-			if (dpb_l0.pic_order_cnt_val > sl_params->slice_pic_order_cnt)
-				lowdelay = 0;
+			u8 idx = sl_params->ref_idx_l0[i];
+			int is_long_term = 0;
+
+			/* Indexes past the DPB mark missing references. */
+			if (idx < V4L2_HEVC_DPB_ENTRIES_NUM_MAX) {
+				is_long_term = !!(dpb[idx].flags &
+						  V4L2_HEVC_DPB_ENTRY_LONG_TERM_REFERENCE);
+				if (dpb[idx].pic_order_cnt_val > sl_params->slice_pic_order_cnt)
+					lowdelay = 0;
+			}
+
+			WRITE_RPS(is_long_term, REF_PIC_LONG_TERM_L0(i));
+			WRITE_RPS(idx, REF_PIC_IDX_L0(i));
 		}
 
 		for (i = 0; i < num_l1_refs; i++) {
-			const struct v4l2_hevc_dpb_entry dpb_l1 = dpb[sl_params->ref_idx_l1[i]];
-			int is_long_term =
-				!!(dpb_l1.flags & V4L2_HEVC_DPB_ENTRY_LONG_TERM_REFERENCE);
+			u8 idx = sl_params->ref_idx_l1[i];
+			int is_long_term = 0;
 
-			WRITE_RPS(is_long_term, REF_PIC_LONG_TERM_L1(i));
-			WRITE_RPS(sl_params->ref_idx_l1[i], REF_PIC_IDX_L1(i));
+			if (idx < V4L2_HEVC_DPB_ENTRIES_NUM_MAX) {
+				is_long_term = !!(dpb[idx].flags &
+						  V4L2_HEVC_DPB_ENTRY_LONG_TERM_REFERENCE);
+				if (dpb[idx].pic_order_cnt_val > sl_params->slice_pic_order_cnt)
+					lowdelay = 0;
+			}
 
-			if (dpb_l1.pic_order_cnt_val > sl_params->slice_pic_order_cnt)
-				lowdelay = 0;
+			WRITE_RPS(is_long_term, REF_PIC_LONG_TERM_L1(i));
+			WRITE_RPS(idx, REF_PIC_IDX_L1(i));
 		}
 
 		WRITE_RPS(lowdelay, LOWDELAY);

-- 
2.98.0


