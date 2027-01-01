Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0130606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 00:17:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Bm3kG9Ck;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DkAvketB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WCxVUb6iUv/Wt3PXjKIdJdEXIRq3y1VxQ+rU42hKLtg=; b=Bm3kG9CksptG6b
	yIc4iCqaEfIRlMuKqnNIvliKxNHbQzKZKaXptatpe/CrF7TpWY/y8KZKBk0YdsOtjSYKTilIBMh1S
	c9vHgcFppxRP22sskRJj+J0HUsO460/Hr38uilMP5fFLWxfuAY0LRmYIatH1kbRcIrhLSLWZ4+FzQ
	kgHXLrfQamBHNe1uAJhcX3zGJjGFjkOmDEaYrcc7aibisyea/5nG8mcUd9Sm8PAVUB6eP/+Q9/OGu
	FU25JnRBT59hEKPr7iFq2Hx2+JFWMciZqdDnhEErxXI3VDqDY2QaVnIJ99MFTIyqxnLv06nogFpba
	HdZZhsvP7Wsa5zDnIW3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQKn-00000000j5e-32o4;
	Fri, 01 Jan 2027 00:17:29 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQKf-00000000j10-2eUG
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 00:17:22 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so71828165e9.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 16:17:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762640; x=1799367440; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WCxVUb6iUv/Wt3PXjKIdJdEXIRq3y1VxQ+rU42hKLtg=;
        b=DkAvketB6gC4tsu2o8K6dG4X0CETs0cz+Ov+49/HZs7Yo2W+NMYTS5ngx1iOR6FHe0
         SSkoXRPLjfqW/G3tuobNX/pf2op89HmuCufYOlLdIZx5h68lBZfzQDl17x9x18wmkQ4j
         lV6CclDfgSeYTK2PVUXrFnmeZMu948EDG8vZMIJYwWUcRsMNAlOb1UOAuXtpPDmyotEz
         TDF4rBeJqHnf4JHGt9lGaDK2EZi43KQiZiQx/AkbspEC8uqVUEFhVP6kJYtZjxVEgT/R
         BSszhxv4CUqESMMT1DKWhMHb4jVkuH6ZG20iwFNQs7l6aNWrsL3mmy4BHjE0xNHPrQXM
         M7BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762640; x=1799367440;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WCxVUb6iUv/Wt3PXjKIdJdEXIRq3y1VxQ+rU42hKLtg=;
        b=YyFqUjZIgWJvyvm+lWSuJFXwgOXqBnvQBnbr5JyuVerB14TjIeisqahSEbQRnGUAc0
         RtiSCVLcxEcb6KULLsbpWI3LHIyVBfI42WXbvlM/TB9N0/bFB8JlcO/xX5uSy6JBoFSj
         v3NLeeipkpFF4ivM6iQKX1vnZBIXkz9B2PAIuX0n5npVQppPJkJRp74YZ+/v1PkyXhR8
         mDeFuERNqlDYKzEia0YSN4ipaLcIQTHWopsMctEH94dKh/diKweHURrY14E3axxxnMPi
         xi7LQnFrnQZsuOKEiARdlgob8rvCiB3lBkKlaHywKCqkg3u41V5wYaTHC0mK3MlNQxXy
         6nGw==
X-Forwarded-Encrypted: i=1; AL+hErFml2DD7jVpJIrhHwp+X+dK3OfMqTaFMqTgTBLIhOwaafY01CBDFkLBdchqcpXr1XC5kRTc6Km68T81f3LwiWmB@lists.infradead.org
X-Gm-Message-State: AB4q+uFj1hZpPZ86wq/Zm6+aGuV4leTUKmM0kROHNXyTdWHS82PLOQxy
	0P32/POHaw+8Pyl5M2ntiCmEEc9C/Xr76cY07lqj/4ghCefVxKT39a3S
X-Gm-Gg: AZFdTZfPFQfHShZs0bVPb1mZzGUhtL1Ww5sZQwS0RWGdjV5dTgBaGbU3c972ZA5ONJs
	+v0larOJBh8MuXfUGdKj2TpI0LcpAuBnU4S2vYXN0a87VWJlIdcGpM0xoKvwv+F4QPEDfsxdr3j
	+WUX0z/Y50bNhQEzKuQyrmpEbOZtlyLvv99kPW2Vubt81eg8nX3aBl+zXdRdnLDT8zuBABkcEQk
	xztfMEUejldtcgffAQP72sIF254adZGTmDp/t7iCw5QxoYBYxYRTIiRTZT0YPatOOWB1WDM17wF
	ic+Hrg9W58ABnMKHSy0BjSeOoNUSwVTWkAeGXom2EDDN9rajuPbaEv0psWzqL5aLaWDOdsvuVif
	xVmD2b4vmkBiWTlfIFIp7MNHJOfoTrgo8okHD+8qzXnyhHT2h11jIz3zrzlrnMdwIZPKqX7QeuV
	KFZpqystNRuNvBCizvpK7QBDRYvnFyrELS3ChlSyukcc3ISP7QMOzduZvw+b0i57pE5fSjDS/S2
	Nrj950J4qEhFPnDjx+Mt3FKkg6sPkIRQp2dyAk57Tq8tt/AYvtCqJiX7I//UH210CK3C+gheBqK
	Fg6IyCUszxOTsmR9WJ+AFZmSgCab7wyuqw/xLVu8INAyZCJ1J1bSKl+y+w==
X-Received: by 2002:a05:600c:4e8f:b0:4bf:4883:848e with SMTP id 5b1f17b1804b1-4bf4883874cmr49116265e9.31.1798762639648;
        Thu, 31 Dec 2026 16:17:19 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm72202096f8f.25.2026.12.31.16.17.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:17:19 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:17:10 +0300
Subject: [PATCH 1/2] media: cedrus: h265: don't index the DPB with a
 missing reference
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-hevc-ref-idx-dpb-v1-1-4e0a5c5e8604@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762635; l=2752;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=LeW1y7pQd+JQBy55aMK/TulsWG6DcunpZaUCnDzyRDU=;
 b=nxtg9czP8fL/CM9D8m6xJtxZM+CGp4aqnKUo8qQfdcwXPTbO26qoHPUkphLszXRO3Kw4aw41Q
 VUqf78Pey6mB44QJZLYzXgPkS1gtUCaofBTafATCispKkpZVoninyYU
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_161721_692662_86D91AA8 
X-CRM114-Status: GOOD (  16.51  )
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

The HEVC slice parameters carry ref_idx_l0[] and ref_idx_l1[] as u8
values, and the core only checks the number of active references, on
purpose: userspace may put an out-of-range value such as 0xff in an
entry to mark a missing reference. cedrus_h265_ref_pic_list_write() and
cedrus_h265_is_low_delay() use these values to index the 16-entry dpb[]
array of the decode parameters without a check, so such an entry makes
them read up to about 4 KiB past the array, beyond the control's
allocation.

Skip the DPB lookup for indexes past the DPB. The index itself is still
written to the reference list as before.

Fixes: 86caab29da78 ("media: cedrus: Add HEVC/H.265 decoding support")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
 drivers/staging/media/sunxi/cedrus/cedrus_h265.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/drivers/staging/media/sunxi/cedrus/cedrus_h265.c b/drivers/staging/media/sunxi/cedrus/cedrus_h265.c
index f10178106b..0cf459277e 100644
--- a/drivers/staging/media/sunxi/cedrus/cedrus_h265.c
+++ b/drivers/staging/media/sunxi/cedrus/cedrus_h265.c
@@ -185,7 +185,9 @@ static void cedrus_h265_ref_pic_list_write(struct cedrus_dev *dev,
 		unsigned int index = list[i];
 		u8 value = list[i];
 
-		if (dpb[index].flags & V4L2_HEVC_DPB_ENTRY_LONG_TERM_REFERENCE)
+		/* Indexes past the DPB mark missing references. */
+		if (index < V4L2_HEVC_DPB_ENTRIES_NUM_MAX &&
+		    dpb[index].flags & V4L2_HEVC_DPB_ENTRY_LONG_TERM_REFERENCE)
 			value |= VE_DEC_H265_SRAM_REF_PIC_LIST_LT_REF;
 
 		/* Each SRAM word gathers up to 4 references. */
@@ -341,16 +343,24 @@ static int cedrus_h265_is_low_delay(struct cedrus_run *run)
 	poc = run->h265.decode_params->pic_order_cnt_val;
 	dpb = run->h265.decode_params->dpb;
 
-	for (i = 0; i < slice_params->num_ref_idx_l0_active_minus1 + 1; i++)
-		if (dpb[slice_params->ref_idx_l0[i]].pic_order_cnt_val > poc)
+	for (i = 0; i < slice_params->num_ref_idx_l0_active_minus1 + 1; i++) {
+		u8 index = slice_params->ref_idx_l0[i];
+
+		if (index < V4L2_HEVC_DPB_ENTRIES_NUM_MAX &&
+		    dpb[index].pic_order_cnt_val > poc)
 			return 1;
+	}
 
 	if (slice_params->slice_type != V4L2_HEVC_SLICE_TYPE_B)
 		return 0;
 
-	for (i = 0; i < slice_params->num_ref_idx_l1_active_minus1 + 1; i++)
-		if (dpb[slice_params->ref_idx_l1[i]].pic_order_cnt_val > poc)
+	for (i = 0; i < slice_params->num_ref_idx_l1_active_minus1 + 1; i++) {
+		u8 index = slice_params->ref_idx_l1[i];
+
+		if (index < V4L2_HEVC_DPB_ENTRIES_NUM_MAX &&
+		    dpb[index].pic_order_cnt_val > poc)
 			return 1;
+	}
 
 	return 0;
 }

-- 
2.98.0


