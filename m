Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4993F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 08:36:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KDNNrP/n;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lYdUhmt7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RZwOnkxz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xy7TokTKxD4jevVaBvhqJP9eOGDv+zg8LSSqr8wMUvQ=; b=KDNNrP/nyAKR6u
	1lCn9asXu9tG0s6777TfhHQM9G1z7FG9zCg1Gdvp+aWca8uSrTolWO0kvm7oY+CdB8TYN/viDERV/
	mV7oIKQ+yf7WFTDpNbVJ263Z5Na8u/ERo0zzCqOv+33ZMwya329JpRaYdk+5ggS11atpJzoi3iqDX
	+2QLeich/7KjVgGnPB2H/15kTzxSTKhgSYhHsg2BmvnaUaVMJIfuW3I68Zs1Vk5mRMYvGy8qijwOq
	l2kidXMnDGphp7zVBNrfdgvDrSTD36ZeanlrvjBbz+LtWc/DRM6ef8W5EsHOdVH4ivXi/tL2TQjdr
	ZoOGFq3rdG36OJg69qxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYsO-00000007Us2-01XN;
	Mon, 21 Dec 2026 08:36:12 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYs9-00000007Ufn-3FWY
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 08:36:02 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pd66784717
	for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 08:35:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xy7TokTKxD4jevVaBvhqJP9eOGDv+zg8LSSqr8wMUvQ=; b=lYdUhmt7HPd1a45R
	3DT9iM7jKRmiVBA8X+wppvvrrCgLHVbWqLaK//a4JkXXWGZOxE9kkxWhUeuS1rOa
	Md2bzmkL0lQjsfu3ZbyfLBfLw6mJ0edQplxOIUzxD68UqR2D9iZrV2e5VIlIWr0+
	wkufGPlAw4TNnCZVTkB/6QOwxeVK5IjdGtsmwhVvOo75IU031iPoE3DNG3fmCuIe
	Cb/lsATtoR+dY6m1qRhzn8hANvF6R84C3gOjgaihY8VZHZYbD7EtoQsQoS/xwLSu
	CIITBN2ANd6DyaXBZi4NuJlEt9XSl4u1HkU4MHWU0bzFEyuOM/xhU45RxWd+If7I
	iu6tag==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79w6rx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 08:35:56 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94e09c4d687so669880285a.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 00:35:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797842156; x=1798446956; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xy7TokTKxD4jevVaBvhqJP9eOGDv+zg8LSSqr8wMUvQ=;
        b=RZwOnkxzjSFO6G0g5zgWPgIqvyNH7tH2sVGe7N74td0hyRdUn86F2HT87eqr0N//+j
         PrwM9p++jWIhXcYqn2Sug0nj3ZxjHFtsQff9046vbSL1RTMaEsVXtDGsZ+OKZM79ieW4
         jrJ5fFQRpp5tbQZR/GyrnGp/gQfwfEQhevUbufhJ9ppYUiBMzmgxXWq9b8hxhBKHy3wQ
         PyuspcubU3XyxdlOuS3+geUdrt9NPouVYmMyHosPm/PZgVyGZaCzuzAFMWcsCvpf3ZV/
         4rSAj7At9ljmkGTboJ6v/mB8fbQwYH3Wil59UGmyiIw1EmYfOV1yxrp9WEnC03SyjMkM
         huRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797842156; x=1798446956;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xy7TokTKxD4jevVaBvhqJP9eOGDv+zg8LSSqr8wMUvQ=;
        b=HRXbYOsRIBSzId2/SNFny+3Wa/cO/zK7ZfjcFrm5Ygh2vpZw8xq8Kgps6PkO9MSaWK
         /kxX6S1M0fJtxF6Yv8/R4QrR7ZutjFW/xCXW8dvF7o37FS4WNQ/i7iy5m1Nc71KTmXXF
         bL92MKQl60cjKarPnHJZ4VwjjUppL5RTbL+UmTYOIECZYMBvvKW1OiUP6yieZ54XLjjF
         sYl5py6gCFr65WUj2bH81w9xTdwEVFcYG5gm+bfCiBaLMwlcdMiGR2+Dwj7713TcoS3K
         CLck7zvb9w26TBhjEOa+1IopqSX3N8cNf9Co2/OjHp5PyFxRKSoJl64FpuX3Che9xJSm
         oa+A==
X-Forwarded-Encrypted: i=1; AL+hErH4vJ7LVRDkgMrNVr3WcBaSZvILQD7w434NMAuXMmFB0O1GoXmFrgr1N35WGd+/T66MAfwFctjoyoYqKvKMANAj@lists.infradead.org
X-Gm-Message-State: AB4q+uGYfFOIk8CWZ2YsMeSuQ09nBi3QiT4jciOlSe8UbC+7NJblzM/T
	VcO+NyyPuaLuN5r5c4eHn6dtOvH9xFfGkgpw0Vypb/pEyTnAeHIFfmrPfL/CUWk8f5R+gzAmjwk
	yVK7hUP4REca24V0Z0dvszOXZ2tqrY/XpVdZh/8854vrVho7c3nCFUm6L+3u/rmIJIWesnZhWOU
	ZkmA==
X-Gm-Gg: AZFdTZfYFy2Fa2HBzvCpxM/7nW1v2Tr+KcQaxrUAHmjIBSW6sJMoy+a+86FFfXu8mzd
	ihWWoPE5xvCAmYXo4yjRNOwISlvemhBKh3uleYAOS8LAnT4TCQmXAqLyauS6MvXvE6bKUrjuXA8
	F+i1MIselGSysI4XjqPDhl+Qm4A9fFaZa8WYXI0hdqgJwzdYRSRU6EW5jCxvfET51I0TaTWNSUB
	4iOFIFjr3kl3Tgl59RfH0VlpdGCGJUXL6dgKzUjVsj7tNU7ZJR41Y1zYoLac8lJiaIWpY3gA7kK
	M93EakopoetR48AZnR+cOgqJu1V8JBQDipn7rH/kOHoektETw767GlhgvXESEVlNTKVZDuTzZe2
	mzJxncB77UIh+COGiNyBXJGzTRk4+i5wjfASp5dL1Tty2bYFD6JCwBS4zqZ6jH4BDQXA4ptKU98
	cnpu+E
X-Received: by 2002:a05:620a:701a:b0:94d:5ad3:f737 with SMTP id af79cd13be357-951dc634296mr1092089285a.25.1797842155817;
        Mon, 21 Dec 2026 00:35:55 -0800 (PST)
X-Received: by 2002:a05:620a:701a:b0:94d:5ad3:f737 with SMTP id af79cd13be357-951dc634296mr1092085685a.25.1797842155274;
        Mon, 21 Dec 2026 00:35:55 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:257:2932:4849:da9b])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65cbeesm160594766b.67.2026.12.21.00.35.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:35:54 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 09:35:45 +0100
Subject: [PATCH 3/4] dt-bindings: clock: samsung: Remove define with number
 of clocks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-clk-samsung-nr-clks-v1-3-daab0fa130a0@oss.qualcomm.com>
References: <20261221-clk-samsung-nr-clks-v1-0-daab0fa130a0@oss.qualcomm.com>
In-Reply-To: <20261221-clk-samsung-nr-clks-v1-0-daab0fa130a0@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        Chanwoo Choi <cw00.choi@samsung.com>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
        Sam Protsenko <joe.skb7@gmail.com>
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4547;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=5iwoVlM0qz2VGBPqJy8L9A+IIdx9XPuFQ/RPzKYZsPU=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKOTnnYjDehwrz5e38Bq+E9R2uYFGJ5N6hM+cY
 ekgyVsbLu2JAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCayjk5wAKCRDBN2bmhouD
 1+3VD/wJah8CU8V3yksvNCaZw3s8KScvwFPTEeN7iQhcR5g1pnWa/sfc4nPJ+kfe9INOXvmLFO2
 euUXWSUIqwjD8gHm5lIaD/T2EUQ0vmzZ+aHSUq/EmFPqRaWMtvtpNAlFjbXycQ8Xqlpm1Eca8qB
 QCw1yRXXndrRp0N8m9pa054Vyt8RryEPIELb7CbtmjnbT2RFpKJOTKan8VJ2g45QdNcigYyVQ4F
 SVdPJnxz8+n99XGMrkDdCC0TeQZFoZ4XBa7/k+GxGpAWysbaT8fRatCybqpw63nTDLn6lqO79mu
 kzfXRbd6Vu8n3TIiFwF15KWRSUZYUu0tktqZkh5qis5PID9xhe//GnsYD2jT0+dJuRTOvUhXITR
 B9Lhy/Px/XsWxPxvblsHRe//XrFCKufCgKhXofwjDh6yuBqLEP5DOGUZz7WD85u9O6QbccuNTWU
 +g/olSkdsF/b2NE6tty+B9f9dewTzSD42J0+oF96ZYb7o7IsAP6r16maFpzSKvgYY4AQgMvALou
 QoYUDSUamziOaAQr5nwcTpRW0lu94kXzeTcXW4Eyw43jTMIFwPbKaaEgtcbG/+ereG7AbBqnEbI
 knlA15dQcky0P0zhSXedl5y4/HkUQCk3tzCHW1+Biv5T5LoMTPpEKPXpkpCxWYab+fwZOv2XOVL
 Sqh9zl//mWMl4Ng==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfXzo59zwQ1N216
 LWYHaA4SCpcla/0l7LGVP078e2jn8RgnJgMN5E9HmjirRpN1zcEfWoJ9a3cw9jyB9rnJtJMrnEe
 nZKfs9lWc0KyYrf89hJtF+rCSXAJd0c=
X-Proofpoint-GUID: VQS5AbekKPzUmJxmCInPzJ2WN_35N_dR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX6oCCswOgcgpW
 FhFi/jlcEaCCyGeEit/uvFPBsesIEpfYhF4DqnEUWUHVzuC8YMndabHifImR2tj4WG3Y5ndRoeS
 pQ6P+yA94oEhnpm39S/Ug29a8kkR6Qzbyv5ozpMdZ7JMRJoT5g8suXFgoh8eUeX/YGpcmD4OM/b
 BDBcI5Cm2p9LuUPixy/KmA7jDFVHwApwxus8g4s7UTZHvT4c73m/g05Pnt5ZLOlQHHsS7fmH8ol
 ywTuqVqcGq75AgIAwpemA5022aFR0SxMd/IOOP1nn1S/Z8M1lWazJzXDiuXrJyc0+7shqEs8agV
 MtFa+o4XCLmLYph2WJvY7xrnOzqh7Xq+In/pac3uq1SDU6ZcvFRRaJ6xoio3g0pWx7GWtoy/6za
 jwwyQ1oDPQg1wFtRrAbkk/kOxob/sK6vTBr85NXo5E1tA8NGkVhE44z080YmnQYIvUHcNogoN/Y
 nejsJxyl4UD1Yxp3prw==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b28e4ed cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=onEvgejoLxs3dw4BOYAA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: VQS5AbekKPzUmJxmCInPzJ2WN_35N_dR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_003557_850118_049C003B 
X-CRM114-Status: GOOD (  15.20  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Number of clocks supported by Linux drivers might vary - sometimes we
add new clocks, not exposed previously.  Therefore these numbers of
clocks should not be in the bindings, as that prevents changing them.
Remove it entirely from the bindings, once Linux drivers stopped using
them.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 include/dt-bindings/clock/exynos7-clk.h            | 12 +-----------
 include/dt-bindings/clock/samsung,exynos7870-cmu.h |  7 -------
 2 files changed, 1 insertion(+), 18 deletions(-)

diff --git a/include/dt-bindings/clock/exynos7-clk.h b/include/dt-bindings/clock/exynos7-clk.h
index fce33c7050c8..fd1324753e35 100644
--- a/include/dt-bindings/clock/exynos7-clk.h
+++ b/include/dt-bindings/clock/exynos7-clk.h
@@ -29,7 +29,6 @@
 #define SCLK_CC_PLL_A			19
 #define ACLK_CCORE_133			20
 #define ACLK_PERIS_66			21
-#define TOPC_NR_CLK			22
 
 /* TOP0 */
 #define DOUT_ACLK_PERIC1		1
@@ -48,7 +47,6 @@
 #define CLK_SCLK_I2S1			14
 #define CLK_ACLK_PERIC0_66		15
 #define CLK_ACLK_PERIC1_66		16
-#define TOP0_NR_CLK			17
 
 /* TOP1 */
 #define DOUT_ACLK_FSYS1_200		1
@@ -68,11 +66,9 @@
 #define CLK_SCLK_UFSUNIPRO20		15
 #define DOUT_SCLK_PHY_FSYS1		16
 #define DOUT_SCLK_PHY_FSYS1_26M		17
-#define TOP1_NR_CLK			18
 
 /* CCORE */
 #define PCLK_RTC			1
-#define CCORE_NR_CLK			2
 
 /* PERIC0 */
 #define PCLK_UART0			1
@@ -87,7 +83,6 @@
 #define PCLK_PWM			10
 #define SCLK_PWM			11
 #define PCLK_ADCIF			12
-#define PERIC0_NR_CLK			13
 
 /* PERIC1 */
 #define PCLK_UART1			1
@@ -117,7 +112,6 @@
 #define SCLK_I2S1			25
 #define SCLK_PCM1			26
 #define SCLK_SPDIF			27
-#define PERIC1_NR_CLK			28
 
 /* PERIS */
 #define PCLK_CHIPID			1
@@ -125,7 +119,6 @@
 #define PCLK_WDT			3
 #define PCLK_TMU			4
 #define SCLK_TMU			5
-#define PERIS_NR_CLK			6
 
 /* FSYS0 */
 #define ACLK_MMC2			1
@@ -138,7 +131,6 @@
 #define OSCCLK_PHY_CLKOUT_USB30_PHY		8
 #define ACLK_PDMA0			9
 #define ACLK_PDMA1			10
-#define FSYS0_NR_CLK			11
 
 /* FSYS1 */
 #define ACLK_MMC1			1
@@ -156,7 +148,6 @@
 #define DOUT_PCLK_FSYS1			13
 #define PCLK_GPIO_FSYS1			14
 #define MOUT_FSYS1_PHYCLK_SEL1		15
-#define FSYS1_NR_CLK			16
 
 /* MSCL */
 #define USERMUX_ACLK_MSCL_532		1
@@ -192,7 +183,6 @@
 #define PCLK_PPMU_MSCL_1		30
 #define PCLK_AXI2ACEL_BRIDGE		31
 #define PCLK_PMU_MSCL			32
-#define MSCL_NR_CLK			33
 
 /* AUD */
 #define SCLK_I2S			1
@@ -200,5 +190,5 @@
 #define PCLK_I2S			3
 #define PCLK_PCM			4
 #define ACLK_ADMA			5
-#define AUD_NR_CLK			6
+
 #endif /* _DT_BINDINGS_CLOCK_EXYNOS7_H */
diff --git a/include/dt-bindings/clock/samsung,exynos7870-cmu.h b/include/dt-bindings/clock/samsung,exynos7870-cmu.h
index 57d04bbe342d..950db40aae5f 100644
--- a/include/dt-bindings/clock/samsung,exynos7870-cmu.h
+++ b/include/dt-bindings/clock/samsung,exynos7870-cmu.h
@@ -138,7 +138,6 @@
 #define CLK_MOUT_MIF_CMU_PERI_UART0			126
 #define CLK_MOUT_MIF_CMU_PERI_UART1			127
 #define CLK_MOUT_MIF_CMU_PERI_UART2			128
-#define MIF_NR_CLK					129
 
 /* CMU_DISPAUD */
 #define CLK_DOUT_DISPAUD_APB					1
@@ -183,7 +182,6 @@
 #define CLK_MOUT_DISPAUD_DECON_VCLK				40
 #define CLK_MOUT_DISPAUD_DECON_VCLK_USER			41
 #define CLK_MOUT_DISPAUD_MI2S					42
-#define DISPAUD_NR_CLK						43
 
 /* CMU_FSYS */
 #define CLK_FOUT_FSYS_USB_PLL				1
@@ -203,7 +201,6 @@
 #define CLK_GOUT_FSYS_USB20DRD_ACLK_HSDRD		15
 #define CLK_GOUT_FSYS_USB20DRD_HCLK_USB20_CTRL		16
 #define CLK_GOUT_FSYS_USB20DRD_HSDRD_REF_CLK		17
-#define FSYS_NR_CLK					18
 
 /* CMU_G3D */
 #define CLK_DOUT_G3D_APB		1
@@ -223,7 +220,6 @@
 #define CLK_GOUT_G3D_SYSREG_PCLK	15
 #define CLK_MOUT_G3D			16
 #define CLK_MOUT_G3D_SWITCH_USER	17
-#define G3D_NR_CLK			18
 
 /* CMU_ISP */
 #define CLK_DOUT_ISP_APB				1
@@ -254,7 +250,6 @@
 #define CLK_MOUT_ISP_USER				26
 #define CLK_MOUT_ISP_VRA				27
 #define CLK_MOUT_ISP_VRA_USER				28
-#define ISP_NR_CLK					29
 
 /* CMU_MFCMSCL */
 #define CLK_DOUT_MFCMSCL_APB		1
@@ -269,7 +264,6 @@
 #define CLK_GOUT_MFCMSCL_MUX_MSCL_USER	10
 #define CLK_MOUT_MFCMSCL_MFC_USER	11
 #define CLK_MOUT_MFCMSCL_MSCL_USER	12
-#define MFCMSCL_NR_CLK			13
 
 /* CMU_PERI */
 #define CLK_GOUT_PERI_BUSP1_PERIC0_HCLK		1
@@ -319,6 +313,5 @@
 #define CLK_GOUT_PERI_UART2_PCLK		45
 #define CLK_GOUT_PERI_WDT_CPUCL0_PCLK		46
 #define CLK_GOUT_PERI_WDT_CPUCL1_PCLK		47
-#define PERI_NR_CLK				48
 
 #endif /* _DT_BINDINGS_CLOCK_EXYNOS7870_H */

-- 
2.53.0


