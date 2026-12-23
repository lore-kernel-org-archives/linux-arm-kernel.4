Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FC15606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:48:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mpPTjYcf;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=asukR4lv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xfmGM6dlWj6q8dN/MRiN8RV/v2hz1rhrVtK7qi2E2Ok=; b=mpPTjYcfPtM9Uk
	9T0fQAdmlqALonCuc8Ky/9LV5l19Yxsb4lUk+a5Vcbm8z51yOb3UjTy0GNUnfyQc+/sripAQ/SvOR
	Bbw53GZSqCRXKzuMKyLbXKuZNz58tR85egVRRrncit91WBgAsmvk3EQGfrEoKk/7m7UrFp1g67YLP
	9Kuxayx1ysEFgchz2MFBMsQQm3+3RhUXGi8bkKpH62dGwM3bFSbez+ZmCOPg9l3aTVYV17Cko08ak
	TULus3BVgnlgcCwecqGXI758yKg9ExTc778em++VpPi7hY3Uy00GFDf+zCZ12ihTcj98FCDLn77zS
	uz2mjo+poLnJ/mbLw1uQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDKn-0000000CGhC-45ZU;
	Wed, 23 Dec 2026 03:48:14 +0000
Received: from mail-ot1-x332.google.com ([2607:f8b0:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDIf-0000000CFoX-36FW
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:46:07 +0000
Received: by mail-ot1-x332.google.com with SMTP id 46e09a7af769-86649c37069so964433a34.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 19:46:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997561; x=1798602361; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xfmGM6dlWj6q8dN/MRiN8RV/v2hz1rhrVtK7qi2E2Ok=;
        b=asukR4lv3shPDY425IGXIN5sGSci9w5XfAnkfMEDOTmE/7MuYUcUxnxzv/zuK+mxyN
         gyBt+8F3NJVsw8QnxAurUUHoAbT6/7X+F+Ht6ce4SuxXZFpGsFa2Dct3BN/zbmYsEcGz
         tAEeGPGJN4CsObKbXmk3h93a0eJ9YJACVlkilQKg5+wCtU+JWIT4VY67XWOMgdK0oY59
         ctUsk5D6wFieepsBATtxRq0n3YtzEbysI9buRzWQqwXEQ75Du5Iy9jAbaOFpyxyYab6V
         xM9r6dD5L4iqduu2GD531ToWVP7195FrY9A5xUCHljP0jslVsdgTKki2nZ4MN7oQ2DuI
         oS3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997561; x=1798602361;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xfmGM6dlWj6q8dN/MRiN8RV/v2hz1rhrVtK7qi2E2Ok=;
        b=c2KrROCv56i0xDkaWxVBL+z8zLpRuwLNPYU+WjrWLSs8vY9zG2IpIy7S0UscEbP1aX
         rMMdjNgue8Mb2xAp2xodGNH6KpAW9t9xJB0WFD5r/EygnsgCFUOGAMZ/J1VnWxtGbMwU
         09vIzYXIp/3TrvJTQcUmDxyJCiCvipPZcQmC5TfEaQ8kr9aqPct41q25WjSXgZP3E1Si
         L5yyXu+9CeF5sSxJ1ghRK/v9jcGj+7rtIWlB6vPypfJoIYcCqtAol4AHS+QQ9XeKsjaJ
         ZqeifvXuTNbnGfNtiDMaMuSC4W/5FV2wSN2WTCoOCorS1wvjrvf1c22V11v5wvIO1Q6l
         7GCQ==
X-Forwarded-Encrypted: i=1; AL+hErFeJMfTw70nAm+k8dzUCFDG8+sSwJAicWIlo7toOkf2cSYFTiLupAorcx9jOxFhGwJnnC5V2/jJWpCaufgFFM63@lists.infradead.org
X-Gm-Message-State: AB4q+uEcftjeypZHMMpBZi2z6VQxFSuDH2CgDHBbWa34dIpgqS0eJy9K
	Bvf7RPN++ixZHiJhN+XdL/5oTe5+UzN7SBOIZPOLghv4OCb+vnrPIcmOrX3wZ4UHIl5vLmTVPdT
	qG6No5ic=
X-Gm-Gg: AZFdTZdnjAjfPsZBGq4BNEO858KczBgnali1NzTZWT+tT+9ep1xBqnoIX89ET4NtDD1
	IXq0DtJ0vF9zpcGPuFtNYQkEmiWbx3QmTOl2YYcT2wAbyaEUILngQhSopCG+Jl52AXWGcLOjpCl
	RMSsE7a7HWUG3zziZu73PAVd/MPt0agFa2LSPErZGVL7jNteKVhEAVFZQHN+HkboxAGsIwPnjbi
	pjFKIbMGTuPNsPnluE4ycC134vCckjfT9U1Pa5Rogm9jhJnXg3xnhj6MwLp8XnBE4aQS8rLD2HJ
	wNeYHZ3PmYT+s91MIIM3J26fKBCCyGkvi8AQPyk+H01TO4IEfIKvNKj+OWhTG5qHshqIX31xVB2
	z9mflNyMVbhMBdrJelAuK0jZAQO/CAqcyzXWlXVthQENU88VsFto2CFTK0NIVuAm7f1NI+X4AD8
	JujMf+spVtNFgN9aqABSlYDzmCMB7R0sa5lfVIbVRd6CHofI/vaUk6CFo8U6fkJC+m4RH2NwTCm
	7VNadQRPnxIrqFkKegOgsADZv2IzbJluf/uQYuTCCaBz8/Dh64dP4D7cF8QWTBfC93lebfn4fCr
	EBnjTaLN/mViY9Yd/MJY5SDlCe/BB86dCuZTZdIiQikogIVq66Nw+eipS3XpeUVbSEIEfujhbdh
	k+pZ0W+P+fHWh
X-Received: by 2002:a17:90b:5109:b0:3bb:96bb:d146 with SMTP id 98e67ed59e1d1-3bbbbbd6d7cmr3775238a91.67.1797997252236;
        Tue, 22 Dec 2026 19:40:52 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.40.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:40:51 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: tony.luck@intel.com,
	reinette.chatre@intel.com,
	ben.horgan@arm.com,
	james.morse@arm.com
Cc: Dave.Martin@arm.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	fenghuay@nvidia.com,
	shuah@kernel.org,
	skhan@linuxfoundation.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	brendan.higgins@linux.dev,
	david@davidgow.net,
	raemoar63@gmail.com,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org
Subject: [RFC PATCH v2 08/25] arm_mpam: Record MSC request PARTID limits and RIS entry counts
Date: Wed, 23 Dec 2026 11:39:03 +0800
Message-Id: <20261223033920.69380-9-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_194604_586515_6F3D4F44 
X-CRM114-Status: GOOD (  15.48  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An MSC can accept more request PARTIDs than a narrowing RIS has entries.
Record the limits separately so policy groups can use the larger request
range and identity mappings fit the internal range.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 23 ++++++++++++++---------
 drivers/resctrl/mpam_internal.h |  5 +++++
 2 files changed, 19 insertions(+), 9 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 02ae535be..6daf19914 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -1140,24 +1140,20 @@ static int mpam_ris_hw_probe(struct mpam_msc_ris *ris)
 	}
 
 	/*
-	 * RIS with PARTID narrowing don't have enough storage for one
-	 * configuration per PARTID. If these are in a class we could use,
-	 * reduce the supported partid_max to match the number of intpartid.
-	 * If the class is unknown, just ignore it.
+	 * Record internal PARTID (physical) capacity for usable narrowing
+	 * RIS. The MSC retains its separate request PARTID (logical) limit.
 	 */
 	if (FIELD_GET(MPAMF_IDR_HAS_PARTID_NRW, ris->idr) &&
 	    class->type != MPAM_CLASS_UNKNOWN) {
-		u16 partid_max;
 		u32 nrwidr;
 
 		err = mpam_read_partsel_reg(msc, PARTID_NRW_IDR, &nrwidr);
 		if (err)
 			return err;
 
-		partid_max = FIELD_GET(MPAMF_PARTID_NRW_IDR_INTPARTID_MAX, nrwidr);
-
+		ris->nr_intpartids =
+			FIELD_GET(MPAMF_PARTID_NRW_IDR_INTPARTID_MAX, nrwidr) + 1;
 		mpam_set_feature(mpam_feat_partid_nrw, props);
-		msc->partid_max = min(msc->partid_max, partid_max);
 	}
 
 	return 0;
@@ -1165,6 +1161,7 @@ static int mpam_ris_hw_probe(struct mpam_msc_ris *ris)
 
 static int mpam_msc_hw_probe(struct mpam_msc *msc)
 {
+	u16 intpartid_max = U16_MAX;
 	int ret;
 	u64 idr;
 	u16 partid_max;
@@ -1231,6 +1228,10 @@ static int mpam_msc_hw_probe(struct mpam_msc *msc)
 			if (ret)
 				return ret;
 		}
+
+		if (ris->nr_intpartids)
+			intpartid_max = min_t(u16, intpartid_max,
+					      ris->nr_intpartids - 1);
 	}
 
 	/* Clear any stale errors */
@@ -1239,7 +1240,11 @@ static int mpam_msc_hw_probe(struct mpam_msc *msc)
 		return ret;
 
 	spin_lock(&partid_max_lock);
-	mpam_partid_max = min(mpam_partid_max, msc->partid_max);
+	/*
+	 * Legacy controls use the same number for the request PARTID
+	 * (logical) and the internal PARTID (physical).
+	 */
+	mpam_partid_max = min3(mpam_partid_max, msc->partid_max, intpartid_max);
 	mpam_pmg_max = min(mpam_pmg_max, msc->pmg_max);
 	spin_unlock(&partid_max_lock);
 
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 774df774a..c0f5f849a 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -93,6 +93,9 @@ struct mpam_msc {
 	 */
 	struct mutex		probe_lock;
 	bool			probed;
+	/*
+	 * Maximum request PARTID (logical) accepted by the MSC and its RIS.
+	 */
 	u16			partid_max;
 	u8			pmg_max;
 	unsigned long		ris_idxs;
@@ -412,6 +415,8 @@ struct mpam_vmsc {
 struct mpam_msc_ris {
 	u8			ris_idx;
 	u64			idr;
+	/* Number of internal PARTIDs (physical) provided by narrowing. */
+	u32			nr_intpartids;
 	struct mpam_props	props;
 	bool			in_reset_state;
 
-- 
2.39.2 (Apple Git-143)


