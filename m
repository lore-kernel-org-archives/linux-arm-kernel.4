Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EA0F606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 11:00:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m/7bGjJa;
	dkim=pass (2048-bit key, unprotected) header.d=aurorasilicon.org header.i=@aurorasilicon.org header.a=rsa-sha256 header.s=sig1 header.b=CvoiL0U7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TPz/SyRTjAwRu69R2k5rZV0uKYqcypmk0RUPWHweQSA=; b=m/7bGjJav5T+k9
	yqa1wRU13uz2g6wpu+zLO8iXOoBGmicCifSYh8J/17o+Mau8SB7WmY9FF7H3nVJ+pd+pWWW3S/tEW
	RT266kMKdLhQk/LvHPSvZK2nxG6PNNCyJ7xzPgh8AX5YChUnqOx40JO+cGcbEh4a22IdAV1sAwvOp
	wxIUu9pY+45K6VTr/7I25kPhOCWWGedDqtxkDWMZBVNxmrdRjXkLtyGj/t5okzNq6mxeiP+/HOBLr
	TP8eVNt6BSxalkMo3gwr9S8r+wd4FjXUVR/WBWgN7r1flR/pzAfeaz0VCQZKJoq8+sYVcAeCD27ro
	9MfUhNkNzEIamnyxXCiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKqA-00000002uhP-37Gu;
	Sat, 12 Dec 2026 11:00:34 +0000
Received: from mr-2006k-snip6-2.eps.apple.com ([2a01:b747:3000:204::70] helo=outbound.mr.icloud.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKq4-00000002ubz-3cDM
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 11:00:31 +0000
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-2 (Postfix) with ESMTPS id 78B4E1800303;
	Sat, 12 Dec 2026 11:00:24 +0000 (UTC)
X-ICL-RepId: 01a269e9-42ac-7156-8923-d767f537e1f0
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aurorasilicon.org; s=sig1; t=1797073228; x=1828609228; bh=TPz/SyRTjAwRu69R2k5rZV0uKYqcypmk0RUPWHweQSA=; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:x-icloud-hme; b=CvoiL0U7Iy/t/LgCSrksZOjOSu/Hnz2j8PqGpEUZ/qFyijYRIAx83NhC1on4ZAxFEwVMBnotHs9E965A0mjxndPm+CIeLWhcRBcTM6yVN39t5yOB3svCnyF9Lu/EbN+QbPiheRK0NAPJ364254q1CS9UY8aXGKqjcnG0407/FHhpF58NNhA03WF/lJn0W0QwVjJ2+wehlnvbnfg26GrDwuzul6KZuT9ntfHs6OgEcMBfC0Sk7ERWBuHaP55dNEH8q1Q6LrDwwNINiO/lV+96AVlbiWf2XO/eMB7wHcVWaYNYxN+3gbGz0LJ1p+Eh7HUf0raj3zDsUZxV4peFogvxFQ==
mail-alias-created-date: 1786334582283
Received: from [100.86.161.70] (unknown [17.156.200.36])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-2 (Postfix) with ESMTPSA id 8BCE818002A3;
	Sat, 12 Dec 2026 11:00:21 +0000 (UTC)
From: Ryan Murray <ryan@aurorasilicon.org>
Date: Sat, 12 Dec 2026 22:00:09 +1100
Subject: [PATCH 6/9] arm64: dts: apple: t8140-j700: Describe the
 framebuffer power domain
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-6-54315d7a72ec@aurorasilicon.org>
References: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-0-54315d7a72ec@aurorasilicon.org>
In-Reply-To: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-0-54315d7a72ec@aurorasilicon.org>
To: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Neal Gompa <neal@gompa.dev>, asahi@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dj@aurorasilicon.org, 
 Ryan Murray <ryan@aurorasilicon.org>
X-Mailer: b4 0.16.0
X-Authority-Info-Out: v=2.4 cv=adH0Dhot c=1 sm=1 tr=0 ts=6b1d294a
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=c8vfPlyRl1mTKFn8zNL0:22 a=swJqQDZ2nBgzo9bayqaB:22
 a=CKCxWeCRAAAA:8 a=InFr0s4YJABs1_Or4v0A:9 a=QEXdDO2ut3YA:10
 a=98DSvwJP-PC3Li7B9DIO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA0MyBTYWx0ZWRfX+dICJZ96qLBe
 Nx1a5sdfhJau0kC2i/pte97StGiI03vB0WYuRvayz9G2CkH7cHxJ5jBNf/kg6LQ8qCtcPcdLuDx
 dJEZ9EIk3zq2fPwCeASZ5X8Esud4G19jG9aG7CW1enlw3pgQ6emu+2CrqDgOERkVqGvALaTmBhS
 9nBzTVIy3a+phBTg3Ddm2o65l/cZ1bL8UiMXLQrtJ7DdkigTgDouZFn0ipc1LPk6uVYEEB4K14U
 udbxb/b3wiwSYS/MwBxyRsXJjMgFdEoNWWJo/SPWI8m8oIJxOf5xW+TRjt+v5VHNcj+l9YqJoW2
 E0y1NpJzLDBAVKrxFfOrBxzwRVmPrKGLJL/SV9asYH+4TwbDekS896sEIZ0cmo=
X-Proofpoint-ORIG-GUID: 94wv3JEPfdMKHRqyjWTdu-022xp26prC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA0MyBTYWx0ZWRfXyOik6ds6G/0j
 EGxAxdOrDRubK1NvwBF3wPr0nv66t+E+lOEKfehpvR9nfThFfmnWGYZpVaJi2zpHXUY8oANRpWY
 b26Abq6JvLbGm+PsS8eaae06Xe+WTT8=
X-Proofpoint-GUID: 94wv3JEPfdMKHRqyjWTdu-022xp26prC
X-JNJ: AAAAAAABeKk9WcBub+KNmveh8/cBo0Yait17xM47YKuTmcTYaXvHaOoE8EOmtxfbmFG/Ly
 dbPgSAO21Tp6wgGo2WECUaWj15Hdb8Dg0eFpaeIM5ocpU2z8iMxM4H7m+pAtYODwMGN71Z
 9qmjvAJZ7qKM7t54tmi7/VD3YX3FwPSF8+jrHXDjV37cgqRgm1wDYjn5Bh+n/DcwHYXUPF
 l1spFgu4eSXZJivDHTRn8gcdZhDkyLRMC7JtNoB5hfIWijo2cKYKi8n+z5UnBg59E95l6N
 Mksan5VZiWY6C71gAsBWRNYKRoLBrKhDI3UPUKLzGVpiwgNBdptAk7o/NhBy7OWrMq/rLb
 vFpDItUfpvrfJXsaSP5e7ma8nvTTA+QSbS5Br6BAy6FgSXFNUh/jAwukgYFyNDRSYgHaxx
 drsV+zYnBLchLW0rBYHQFKy5MZwFcyFc5oo5J4lV4o0pOepypJSvo/4HyTQnfgLMiLCNAY
 AbSIhAKsaZJOYNt4paxCcofd+1CIFFHSWdL9TGfpI6bQc8LpJ8qbhMQpchRIPHPB47PlEX
 TvDYsXYXk4Uz2vHk6FHxn8mqJTaW/t4SakbKL9OVy0yjr6us707S+AO/fKZOgd+/qw22Hm
 5xui7Xj+SP4ldED92FMQjjr0HNUDJLoUhdWKzES0lvtBX6oMDR+muIHWYwvbRAfQ8uOgDO
 2CLNUh9FKeiWscPjB3WxLPuGbm7XSCFY5SPk4JOF/B4gzG4OKbccL8/p1mdW7mK+ImUMr1
 H6Cf5CRMfQb2mX14gLvWaEvQXkQIX59FYZuy8DUMX9hB+nrBb3R9o25d2hh4+RA2LyeZMi
 ZACFe2iABYp34uw+ERksxG4Q5T46dCrG6vE/b5crjbifp8L0UUw9gIKmq3id5yfr9i+Wyg
 ==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_030029_112006_301283A7 
X-CRM114-Status: UNSURE (   7.64  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The boot display on J700 uses the internal display front end. Link
the loader-provided framebuffer to its DISP_FE domain as on T8142.
This records the dependency without changing the always-on policy
for the display or taking control of the display coprocessor.

Signed-off-by: Ryan Murray <ryan@aurorasilicon.org>
---
 arch/arm64/boot/dts/apple/t8140-j700.dts | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/apple/t8140-j700.dts b/arch/arm64/boot/dts/apple/t8140-j700.dts
index c83c31db9..07a272275 100644
--- a/arch/arm64/boot/dts/apple/t8140-j700.dts
+++ b/arch/arm64/boot/dts/apple/t8140-j700.dts
@@ -30,6 +30,7 @@ framebuffer@0 {
 			compatible = "apple,simple-framebuffer",
 				     "simple-framebuffer";
 			reg = <0 0 0 0>; /* To be filled by loader */
+			power-domains = <&ps_disp_fe>;
 			/* Format properties will be added by loader */
 
 			status = "disabled";

-- 
2.56.1


