Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2806A606A326
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 10:44:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gnw1batF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IueCntTO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WYHLDkUsC/vGlPPj0LACWq9ZpGzfikQfFOFJiuS0Zm4=; b=gnw1batFjvNx3E
	w8JvlDoBfLXhUqY0tNfOS+OXCTtNw4YNBfB7af/SM7o2pndS8KeDaJ8BQGqcXVk9pvfnHvW2aIksb
	ocT6SaEjJulpfdzReZtLDbRj4sse2p/sdjY6whPckLItmWljUtILjsPO74FY0s927VU6OhZVEvDvq
	yuvZBOI+mvQZfI+b2pMrtHmp6szKg9czaU7JEW8c+UxxwdcbDKIRscNjTpzeZoGljqkOVKj/wMao7
	keVmxjBdNHrJT8sLWA26BvKVs1A/5M1icJrveMNRzafO0zGHsruvRu1b2mA8CIghUbJWjWz/ScZvR
	mTTg94QvOL4WPKGkttkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0g-0000000ACmM-37ip;
	Tue, 15 Dec 2026 10:43:54 +0000
Received: from mail-wr1-f49.google.com ([209.85.221.49])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0U-0000000ACVH-1ZI7
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 10:43:45 +0000
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48e3b22e971so367933f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 02:43:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331420; x=1797936220; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WYHLDkUsC/vGlPPj0LACWq9ZpGzfikQfFOFJiuS0Zm4=;
        b=IueCntTOgydX3U6EteOk66OLjk3elLGqPQ0J0KWRdExcVghuKBsfq7NYSsVH722WCe
         nd0uW8VLR0sHvf2MwhF1q2YZcMWKe1ljTyKGf7z4g+oEuZpqQoi0VXHaMzUzrikVqoFI
         IRYsLkv8czUmQCAX4scs5AdrrGr+RW94IEdwWcqs+GVD0bQaS1p4VOQwCGurgJoo4bx5
         l10z/Q/8SYBvmmFxqVqUhZUxVPQHWx8A/JZIPfDvJvVaoexSO7JT9Az5cjGLm87Cnrsh
         9WV2hZ0jRXmQRtmm+zJENHIg8z/rnBEd6oH1EVq5ZnrBWsnwPa8rqOffNUzla7X8edjy
         hGug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331420; x=1797936220;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WYHLDkUsC/vGlPPj0LACWq9ZpGzfikQfFOFJiuS0Zm4=;
        b=DiEJwhkVb78MdRBedeHL1pm7B9+GtupJ7vwGeWrBcVdnsmEXhrbvVavp8nu4cGlgQd
         puHPpbpwuZecGCDaQMmCL2J5eUn+viIHJ8SnC3c55CyZ8R2ckF0Yg1aw82CApIv9PvDz
         g+WpaRJf2yyUvJGvnKDKkk3vTUCwLN/mxv0icQRhejDrj4LdokGkXsvKB33KAPZc/qYR
         G/xW4FysiJkDexjzi5Il5mS60lCcC2XVVF2Ii3vFHG6lo8RsGnj3nTn4ZXZn/IWyvAu0
         Pwjkwr6YG01QXu02i6HQ67nOLLxgaTnelqXDFuA01PfxX2ks/eCsytPsd6nfkg4yFbk8
         NFuQ==
X-Forwarded-Encrypted: i=1; AL+hErHYSVpulxmrRMKZ9v2xxqTQ3bASnMGUGlKqt/p6PAABYJh9FMmQlF4kZ+l7f7lzU0ymCeYVpVvIMFGR3ASJviGj@lists.infradead.org
X-Gm-Message-State: AB4q+uGq93wZBX7M9tho7bRd3ct5INbzuLma+KZ1k1J419oReleSuOGE
	wVVnB9VYjcfUqyDXzkmxsdGqfdxTOzJh6epP801tc5EvlHH5FsXMlRBt
X-Gm-Gg: AZFdTZdiEgKpo9biBXy2ogN+uE/Ym9CnCZGPoHckMyEvvNkgJNuPF1dO6uehaE+Qu+Z
	M/u+aHcUvjS1ICP9ziZOW7N2N0jWgMUyKkGecKNZZ8rsiFPobDtDash4LtBEulzxukT+ScYp7Lv
	ncTTLOBrYOMQebQK5mq+G/b+wMGUqeV3K0VjLq0AxzN+BSPGA34YRbWx11cgyoNEITb+HmUcKAm
	8IuZblE6G18ZAAN3x9k6i0E2HHsCkgXq0d30gnhV7Rxxq4enyndnuKih67DtCm4i4EgkPvxK9o+
	r9NmpLZ7u2wlQdTuy3sDaNPZ4NrX6RkMG+ZqP6KmR3KqJZWBXd4/69KuDom4PioaZxDwfaCC00w
	f/CXRA4f3U4AqKC75drwY4UzqXmcAubZNR+JfrSgCVx8JlaRO4DP9zEW6oWsxnF9v2sBl4Vr3Jy
	Im0OvtCayy9+CQMTZDJVX+QFDBL3wWZ+X9VfE8lKRNu/owrSpexGNAo0uCTyAiaQZbMCrtODhz0
	ZZbUq/btuYge7DDFZYCQj5yEyk+IpR0BmayHjQVv51IfPgifRIdsRm0Q4trlVT0r9BwGk6UxZtI
	aqroNXSBhOkbjrhJwXVBOCJ3QdFu04Wy40wNzGHLdTLzyQojOOp1c6SUA7nUWzmSbHWZ8dnIe70
	=
X-Received: by 2002:adf:e003:0:10b0:4a4:f208:6a46 with SMTP id ffacd0b85a97d-4e924d46cc8mr2167528f8f.13.1797331420024;
        Tue, 15 Dec 2026 02:43:40 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:39 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 08/15] arm64: dts: rockchip: rk3568-rock-3b: Enable the
Date: Tue, 15 Dec 2026 11:43:25 +0100
Message-Id: <20261215104332.1959585-9-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_024342_521011_BF856E6C 
X-CRM114-Status: GOOD (  12.14  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Midgy BALON <midgy971@gmail.com>

 NPU

Enable the NPU and its IOMMU on ROCK 3B and wire vdd_npu as the NPU
power domain's domain-supply, so genpd brings the rail up and down with
the domain (the domain is marked need_regulator). The PVTPLL compute
clock is brought up later by the driver.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
index b9f09087b..fe5350f2f 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
@@ -383,8 +383,9 @@ regulator-state-mem {
 
 			vdd_npu: DCDC_REG4 {
 				regulator-name = "vdd_npu";
+				regulator-boot-on;
 				regulator-initial-mode = <0x2>;
-				regulator-min-microvolt = <500000>;
+				regulator-min-microvolt = <825000>;
 				regulator-max-microvolt = <1350000>;
 				regulator-ramp-delay = <6001>;
 
@@ -852,3 +853,17 @@ vp0_out_hdmi: endpoint@ROCKCHIP_VOP2_EP_HDMI0 {
 		remote-endpoint = <&hdmi_in_vp0>;
 	};
 };
+
+&pd_npu {
+	domain-supply = <&vdd_npu>;
+};
+
+&rknn_core_0 {
+	npu-supply = <&vdd_npu>;
+	status = "okay";
+};
+
+&rknn_mmu_0 {
+	status = "okay";
+};
+
-- 
2.39.5


