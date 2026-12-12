Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85925606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 11:00:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qLg+62X2;
	dkim=pass (2048-bit key, unprotected) header.d=aurorasilicon.org header.i=@aurorasilicon.org header.a=rsa-sha256 header.s=sig1 header.b=IJ4fS223
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=E7JzbA90SE2lQJ/hv/9GOTeqX6cf8s83o3u7LcjVtfY=; b=qLg+62X2EbfCPP
	zUXfXuvNdFyOd33K70iaeHBqWsUMUmp6+g06tCZDWEaZtiN2xka1dtjhN1a6r3rulFrtdmg8IV/Fo
	U+5L3tSSEJAZo9ABjl/VKfVPWItMc3QkB+WfipW8IRVOVZOdvSwAuEXO7p9dpbupz+FN0T0seU5HV
	W69BjRs/DpbYbIxz7d5FezDq/Lrz7yOQ/6NdQ4SFlr1K49rkuG/zmC/YjXNXaUIWAxeWGubufNkD/
	xbavUhiQGErr8NxvW8GGwPBpqs7nzFa7fLrSSUN4EXICZWaF7c2Manlh5QW356bzXGF+YU1W9lu/Y
	4PToo2U4bX0UnYiKyrPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKq8-00000002udU-0WHf;
	Sat, 12 Dec 2026 11:00:32 +0000
Received: from mr-2006i-snip6-4.eps.apple.com ([2a01:b747:3000:204::55] helo=outbound.mr.icloud.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKpt-00000002uZR-45AG
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 11:00:22 +0000
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-2 (Postfix) with ESMTPS id CB75B18001E3;
	Sat, 12 Dec 2026 11:00:16 +0000 (UTC)
X-ICL-RepId: 01a269e9-252f-75bf-861d-1126a5aeea2f
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aurorasilicon.org; s=sig1; t=1797073217; x=1828609217; bh=E7JzbA90SE2lQJ/hv/9GOTeqX6cf8s83o3u7LcjVtfY=; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:x-icloud-hme; b=IJ4fS2238yJfZLI9u2Yps+T1DPy427bgGqA2uUQExIjLZ0JtNs/lrXQ2u8dQKZluMZsBpf6e9ZFDQ6sMiEBOtunftAvPfw0AnSaY3Ywae6/cSK38ka4iPaGhDEoSm2aprMSu3taTGuXv0xayEFGqcaQYNsqA2Var4j0XqGEUIDBcQufYSas5bAW20FuJs8w8bRDR8fvPY+JXwCqniq3cy0Ti8Ii5PJvsP/8Tru5gtTg2CwzFqjDPwRV9oSGuJbRpKN+ftBnsGcT6NjyFVU1OkPHjvDqSju+wLW2nXSJN82zcHG87f3rmGZoUlnGpKsF4XZ0TeZNrSpTNb76KZOTSHw==
mail-alias-created-date: 1786334582283
Received: from [100.86.161.70] (unknown [17.156.200.36])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-2 (Postfix) with ESMTPSA id A703F18002A2;
	Sat, 12 Dec 2026 11:00:14 +0000 (UTC)
From: Ryan Murray <ryan@aurorasilicon.org>
Date: Sat, 12 Dec 2026 22:00:06 +1100
Subject: [PATCH 3/9] arm64: dts: apple: Use the T8140 and T8142 DRAM base
 for the memory node
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-3-54315d7a72ec@aurorasilicon.org>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA0MyBTYWx0ZWRfXxBkqvOxa0G+S
 QkXNZtZy/aDCRWyU7Bwng11XLqeoIILaRkasmeURvB2U8FKa7TrBtoFvlqTKNexisCGjYbIP9Pc
 vUxLX/2x50WZfO55wZaBTz4Wj3rKc50=
X-Authority-Info-Out: v=2.4 cv=R6KWitRX c=1 sm=1 tr=0 ts=6b1d2941
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=sYGbS-6qQPZkdGeu:21 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=AZoGnDOZhPiq548KR6q9:22
 a=S9oidJ0X30WSrBQ5NySO:22 a=CKCxWeCRAAAA:8 a=_qlWH_JVopHehSfXIs4A:9
 a=QEXdDO2ut3YA:10 a=98DSvwJP-PC3Li7B9DIO:22
X-Proofpoint-ORIG-GUID: mak6Z2GN4d8oNfZHOAbl813fx2VWl-Ex
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA0MyBTYWx0ZWRfXx5RslXoY9iqo
 vhmcWvMY760KtMx4d5AIt+yTj93aVh+fqYBQnnjuf7e620Vo5TeZHojtO5GSVh/5AFWaVS9pAPK
 2ZY75d0k8I0KqQTDAxV99s7Aof5ISmAkTz68WLojc96F0ldfNjk1KLjSrSr+Zry7umhOEDuivuk
 3k3z3JvC2hxNOhSKT256dO1Ywdqo+orc4jXFAWtpnnYXqaV92xigBDSTpGEuuIYbSyCYw8Ug8m+
 jPQ89y9v0eidRNdFr5GXQLKk5mECgqoHGsSDwvckzyZdNl0+JSsUwzlIcibzXnohn6NGptAWrLV
 ILMOUSd8THLHbQPqD8HWCZj1pXf7I7uUVgckcUneJa77euZOAE+m6m4xPsZVXs=
X-Proofpoint-GUID: mak6Z2GN4d8oNfZHOAbl813fx2VWl-Ex
X-JNJ: AAAAAAAB2PqFtN/bzVrZOu10b/RUBWmqhux/2w35iCMvAFUdOzUM7pwFJIWqI3aZw5VIc2
 5RCe/KunPwxH0+J1VA/xEbxgGDcHDYGCpH0T5TzHFs4QEos5E8JulVG4gU4zJibQImfYAd
 l4JoyJQcxNYrlBYEe/8smCyCQdjpIfiE5hxg7xUJwvVCWJ5d1xs9/6SN0pSoa0hxC1h0uW
 BXdtAQc+mdwDK4qtGrROPdGTV6h6/0w2vepvOmvulYdL0t/N0fsoXTWDXv+gkrOeyovBpJ
 O4IiuS+OkcGdSV4mHhPw9ZlCDsiAKKCiMZLJ4iuBu4mBHjcsNYHUQKDMabHzNV7130EERW
 TIJ/ISxKRGgJP8hp/fKl5TGNMsJ6Q2IrnDqXdPslPpRvBQi/kt5KQJimdS9QZXm0kONnlx
 8WN9mcIVGqDWz2+HtUsw5dGL3zBC0DoadUdexK7lg2nnMPgcU21qNHtCuY+oQfXs8l+GbI
 xLaJjX8GUxx0YYWxPKr9N+Vq40f6b+YdEClNQxGxxkrnFZYHzYZd61peIAoaLgh2yXsvFy
 BRrb2INvVW5Hv++K7Z7vw8IarB6og/o7KzuIdEBl210n81POXb4l/qno4wHAKP5tcaTiIe
 Nnyah8SKlx9g4RQmTpr1fzlepHHoc9qhKJ4cJBmwn/bMCC0fmOY9A7YsMozjlx4AqTtbst
 0H8395LIZbRy/LKKNKJ57ojBAW4syLmlW3qy/a01Ap5iwb7T+UTqDxpArUcijAaW9hhtzj
 nZ1oZMqgdy1UlrBzVEZk006VdeQ3mmoXFHFj6iPQDg5lFHigSfm97jIxA3IUiOSiXuZbZf
 sMCp81WFQtRxnsOK0i4qZLdY+tRgk9Xp8yCfOVDFE/begzSS20QVOanM8oWBxtLCCttx9C
 zmwqnGDSi2onFEf07bQbrCxYI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_030020_235574_0B970FEF 
X-CRM114-Status: UNSURE (   9.32  )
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

The MacBook Neo and M5 laptops have DRAM at 0x10000000000. The
boot loader updates the memory range in reg but leaves the node name
alone. Use the start of the DRAM window for both the unit address and
the placeholder range. The loader still supplies the usable extent.

Signed-off-by: Ryan Murray <ryan@aurorasilicon.org>
---
 arch/arm64/boot/dts/apple/t8140-j700.dts  | 4 ++--
 arch/arm64/boot/dts/apple/t8142-jxxx.dtsi | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/apple/t8140-j700.dts b/arch/arm64/boot/dts/apple/t8140-j700.dts
index cdcd44e72..c83c31db9 100644
--- a/arch/arm64/boot/dts/apple/t8140-j700.dts
+++ b/arch/arm64/boot/dts/apple/t8140-j700.dts
@@ -36,9 +36,9 @@ framebuffer@0 {
 		};
 	};
 
-	memory@800000000 {
+	memory@10000000000 {
 		device_type = "memory";
-		reg = <0x8 0 0x2 0>; /* To be filled by loader */
+		reg = <0x100 0 0x2 0>; /* To be filled by loader */
 	};
 
 	reserved-memory {
diff --git a/arch/arm64/boot/dts/apple/t8142-jxxx.dtsi b/arch/arm64/boot/dts/apple/t8142-jxxx.dtsi
index 28983a524..3fa15aca4 100644
--- a/arch/arm64/boot/dts/apple/t8142-jxxx.dtsi
+++ b/arch/arm64/boot/dts/apple/t8142-jxxx.dtsi
@@ -32,9 +32,9 @@ framebuffer@0 {
 		};
 	};
 
-	memory@800000000 {
+	memory@10000000000 {
 		device_type = "memory";
-		reg = <0x8 0 0x2 0>; /* To be filled by loader */
+		reg = <0x100 0 0x2 0>; /* To be filled by loader */
 	};
 
 	reserved-memory {

-- 
2.56.1


