Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31495606A337
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 15:18:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tYUy+dTC;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=liaqVziB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iUwdjy6H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=u8sTIqKZ5alwD86tHAqKp0RgyPFbcYPjSAmTUA0lrVI=; b=tYUy+dTCOdnCpp
	Jk3y+mv2Nh80Voz7wVWGFktN+WsJ71VjU67OQ9zZC3c9vU3oNZ5JGOSe2moRTnm2Z3mi1T0YwepR9
	AiU8EHy/ZUweco8DpcqPQsQYOlS/D8pLhdmv73N8yhkDVogOqlAmfMHDN0WiLqnFdSpHppmQ5NuYL
	OtraAi5DlAiwNz9pnaq2P4RMuyXgVOiJCyo7Ri+G7RJsFmwVAh6vxdKbUz9bgxd1VGcVFUfws6GMi
	ep+nfmtQNYUzbWzpR+M/6CwtaWza3hG3hZUfXEdk3xR2+KwYL/hiLjSa/12Z4Xv8ae4qK8psPRrsS
	7+yWhJJc5xNVUAVu4aGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1dJ-0000000AvPy-08C5;
	Tue, 22 Dec 2026 15:18:33 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1dF-0000000AvON-3wXw
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 15:18:31 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELTRO1304003
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 15:18:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	u8sTIqKZ5alwD86tHAqKp0RgyPFbcYPjSAmTUA0lrVI=; b=liaqVziBap0jx4jo
	owkBotQ3N/TlnjjjcHsGqOz52VzA34XDeLTNjOgmW7Hcpu7/GB2Uun69PQIy9fnP
	IRmr56mC/dG4cRM3crNUxnTOqXz9a2aPfBAhM+Soos+mzT7RXVvr3LStuboLSWRa
	jHBaI23dHjT5meQHA8DqP4BTPGyJbaXJqHiGW5X+wtDyn/m3jgOuk+45DkdYcH04
	/UC8KPojxTNOG7iMxhlkBj2jgszSnyZv0ZE/fmk+Kxteus+O8UVezaJeidt95G5W
	OYxMM3m4JRoiSPiJwzC1tmYgVVZgz00iIkphOnwADg/DASQwlcmt6MeDzyjQSSBU
	9G/acg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj5ta5ne-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 15:18:28 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-95452706a02so190436885a.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 07:18:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797952707; x=1798557507; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u8sTIqKZ5alwD86tHAqKp0RgyPFbcYPjSAmTUA0lrVI=;
        b=iUwdjy6H/MjBl5SF9iXrj1RAir9PyKhVc65jy8sT4RZhKJlYmPgeIy86vAgSkZGv4Q
         ZMp6XOR0g2e9We86vdIy5AQrO2stMHKioDSR4hRlTBGGH0jMeY+a7MDIQlmDzudCeqKu
         pC6TLBIIc+6ftfoIuVCJDXqRW5IwDoC+nYjH+H6xbftJmTYgwMQ9VklLGLt2wtWTEfNC
         RU/jqLGQG6/jRM5OoPYMwsiplnAhn153NiobBeUP/AFw9nYje0DgIyme/ITDZPPidUu8
         5U9g1WYRCDw4d9I1MR7fG4EkyrPoCLDBTrvORSFetw0c5b+YgUNmsDT4mQPj6F+lbudo
         PJSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952707; x=1798557507;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u8sTIqKZ5alwD86tHAqKp0RgyPFbcYPjSAmTUA0lrVI=;
        b=l9FbIPKdxg0RhQEvIAMmPIqua8j2Fv9hVn0S603cKrSVusHm6XPLejujTuDNXdPkRc
         NccGoue37dci09BT028lot4p5Pq8rhn3Fl607W3JjTIP0/Ho9q088a2ZJRydfLBP43l5
         BGvICv68PGCY9yAuKBzJx6zMa/B+4dKOk3bCURuxBcb3cMktzZ8D/s2zMyk+NHuulscA
         r5KysEJuB9kVUJ6KqQ1CMmCxuUCy6+znmkzAyuwRNiGgfMRdbfrBdHdsiM93RzQBq1tB
         N27viIy40mw3nPNUm3/m7lXswK/vgut/LB0kxZVDZgQdhZkc0QAm1/4Dg6Fbhnohx9xw
         TneQ==
X-Forwarded-Encrypted: i=1; AL+hErH9hZv+xqb1D/bBwMTRlsgrRzPonSfB+DrzRoK9Dr1fb2Ackn09MhKP3SiNi4j2WuSoEsb7MNkhcJGYTr4Dac57@lists.infradead.org
X-Gm-Message-State: AB4q+uGoUT8uilsRZxCUTrVKP04P7UTGiMFQiZ+bofrP+vFswP91GDVe
	Yrdrk2WUbzCx2UiCT7c+ZzwjyLIWE4jAbx3+1B0AFlOrM7024UDpP4vziS8sboxEpjDoQpNqx7r
	Fuvj3t1WSOKSAGCwqSb0fdTXdwWv9hpfOIunmtgIbLpwVZNgyi87zWzeUwyw8HN0tqrnSSKP3f5
	r5wA==
X-Gm-Gg: AZFdTZdfgMshkEjW+k4O5MYhvyb+4Eq3mZchMWkpgaYcTSo1Nf26L7ZdMn0HYrRsgbR
	y2C/DX1nThvjki+nxonYRT0DGIj9VLrqxKe786BAmlJEG9XwMB0GnqItf9DMxm8bLXxxu/4pAtA
	c0nHfvRgQWa5Ol1WgRFyccC7nYef06I/9CB641djtdanUmCa7iZJNA518Wm+xSqWZTjIioL0CfV
	OKmh30IrfbIxuZ1JNN94p69G7NZi1LR0aoeArgIoMJw7vGzEiiu5hLb14IwVl8wZ2ViY6UHQmla
	tds6zMPMSUUEjf1O/o3Fh3uF/u3AvQaUmwf7CXGEteRgaoy4p6siig944SLRu52n4W2IqOWcWyK
	0PZfeabaLygknyFASv6JrGQm+zm8SNKkrcDvLrACGziJWjX7b2+nVV3OsINi/nyN0HVkHGdXr1G
	YISWD4OA==
X-Received: by 2002:a05:620a:461e:b0:953:2649:e4ad with SMTP id af79cd13be357-9562c9bdd5amr397275685a.53.1797952707390;
        Tue, 22 Dec 2026 07:18:27 -0800 (PST)
X-Received: by 2002:a05:620a:461e:b0:953:2649:e4ad with SMTP id af79cd13be357-9562c9bdd5amr397266585a.53.1797952706922;
        Tue, 22 Dec 2026 07:18:26 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:69a0:6ab2:3809:175f])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6326besm257969066b.50.2026.12.22.07.18.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:18:25 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 16:18:15 +0100
Subject: [PATCH v2 3/5] dt-bindings: clock: samsung,exynos7-clk: Remove
 define with number of clocks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-clk-samsung-nr-clks-v2-3-331151a43e79@oss.qualcomm.com>
References: <20261222-clk-samsung-nr-clks-v2-0-331151a43e79@oss.qualcomm.com>
In-Reply-To: <20261222-clk-samsung-nr-clks-v2-0-331151a43e79@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2581;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=eXs1AXe8fMg1QBIcwPBAUS1UyMuTTN3zo0QYYPOv85M=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKpS9OBLPYQN6wjgH7tBvft5ML1dTQ49ryF0d9
 Z4mRK4q3ZyJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCayqUvQAKCRDBN2bmhouD
 1zgzD/wJq7P1XRGv+o2WdBSKn9kug/iG3B8xy9BSYQKDJVMQKu0hZkX3XCtJSOw4aFQX0KnUnKW
 LhFu6JSScgCUyfKE2s2Vu7MsImmp1mapsCINN8PThB2JQA+3L4j5GXae33YGlEP7KPCU/fiaMHg
 q5Q0FplIL9nQEwzRi5Co8wBCQ4gdbzLqr/VwEMBWxsUvB2UucKpYLv6Ggv9vqgdGSK9g0Se6of/
 IMWQ9wFplqA/QIn9cB+19awonJyLzuMBN9dKfz+aP5czpx3uGNe/E6YbkOX0AZheJjd7AophDql
 kT3A+/ADEiJGKSU8b9sPh+ep4R0l2/q1tqjuVoqFKUa5EwlSe85USIsNFm9COcMBX3fvVpuKczm
 ABZ7JQXGuboPKLWz8d6fS0QfvoNyNUjqZO/80uSczMDmhAYbcJd9VOx6M1yymLnauFL+Pp0zF9M
 /J1r19xfpf3+nlgoaQC+ZmdQO8RGBQH8uoojkQbT7mTSFPf7WMlgjWjYCrOu/I8M3wIfyRRILjp
 vOrhWduTKvw/3hCFOpBOqRbgsu+ybe6ggO5MS7xa5UGCGf6hUbNf8k2/KMsjXTC8dyrENEqaQyW
 xnAU3Apk4EInRuSPOl4c543nm3n83raDbEi8WaZmeDUniBliTcNt9HUSZdazC18fzyXrbrcjSLL
 8tk9m4KYjfYUXLQ==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Authority-Analysis: v=2.4 cv=XewcX455 c=1 sm=1 tr=0 ts=6b2a94c4 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=40ZadQG_5TSpUFOob3gA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: 124zEQCFqHJ13MLWNgdfirGYwacBTs0b
X-Proofpoint-ORIG-GUID: 124zEQCFqHJ13MLWNgdfirGYwacBTs0b
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfX6FfCfpe54MUF
 4BWXDLQOpw8wyTp2Zg5p/MnkpX5DHCv/Xs5EN7wQleWOLq0q7d53OAhp29851X3p+BDmxHNpGep
 olOVz4wKu/QrNMpOvpKAPaxV6oDfb9E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfX4kjVav0up27U
 ZKbTT8fhNeIZCz+BD75mj4uLDN3kXUmDI1d6GF4zbymQlvxjuZZ+K+Mxk4XQnbQ1hK98ccQQTQy
 Aw7T6MtYOOPFL2eEqS4eg89jsNTBmfrJgMrFMi2NNP5uHBOgY58yts3HLD3SgWBrsKwvpVWYiaB
 0d+l7e9V4tPPPuLbOQZiR3S1bv7yp3DH31Uv66qfD0J3VQ7uE+3N9jsz+xvE663AIXKywW3Cbu4
 HmgqAsE0UyBjv73jVghwxUgnNL2j39ojeoRZ86WrQqr9mJ1muaNNSbu9iVxdYO0f6aISpVuHN2M
 EfzvPdeOEF/q+rKFEeZc73AhYpWd+7W3xTKq164iCT+19s/UTJwX0sc2jH5/7gNfXl80v2tPF06
 A4iFlnwA3Nf/UBHKiI8aucW/BFCmA+zGUtUUB1nAtzQrNkCyVAMHOIVgPhF6iyls1U7mDSnKOAm
 C7cuZcNA3DjQjDu8DVA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 clxscore=1015 malwarescore=0
 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220044
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_071830_097587_B91C4533 
X-CRM114-Status: GOOD (  16.38  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
 include/dt-bindings/clock/exynos7-clk.h | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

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

-- 
2.53.0


