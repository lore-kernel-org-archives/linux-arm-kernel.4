Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81CB4606A336
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 15:18:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZBmoqKRw;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oiBeSTqn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hMnFatcS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FmTrV4xEzweE+Si/rkRoXiuXCbVNTKqMr/7euQHvtW8=; b=ZBmoqKRwPSM/dF
	T5jHBpqnkQDixBqY2W6mfnJQ4/5gTmFYvj5zQXT4Ud3rRC0ccgYZBGqL9HCE+y+PgwzkvQsYj1vlZ
	84CcBcMeVbzJqAW2pADT95FWZOrJyANc+syo/XmMrhpdibuQGyXXHMyWidwNitYhUbUVV1ttKecyW
	M8ZqLnhBC0hUAT7a8VIXvWRcuY1pVuzBIuMWAZhxcuU0KkBehxua5FGebpkDIVL/sfpCP0hP8pElt
	zoxwkC7wNKaK7G6XWXIX0mlqJX01GmpWtdOQ8FBWOpylfu9izxEPLdG9YnFfcBasq3L3q75wa7arJ
	mBQQ9Ts9f+XaiHOf/6Eg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1dX-0000000AvVT-1VBE;
	Tue, 22 Dec 2026 15:18:47 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1dL-0000000AvR2-0tZK
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 15:18:37 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMF76hZ2820549
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 15:18:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FmTrV4xEzweE+Si/rkRoXiuXCbVNTKqMr/7euQHvtW8=; b=oiBeSTqnCxrtYfx1
	CDodHeCLBaUR1zM8APgx5n1TDeWdKcxISAjcI5VOpJLYmRf6zkDcfxietbjkBpAU
	yiRTcecm54H8b7bF3H+91kCUkk7qAGvDNj34VEXqhCbx6IXYhA+3IwQFlN70sjSG
	Fhl0IPjhMx/NsI5YjRsJVZZ08o9uLco/BozmhU72xmINfAPl/lPND0ECqSxepyPK
	/MYCiBzH4raQ5lY5VMHeCGM4it49aXyaoRIKHCjtteacRUw1wMKVWRNcrxcNZ8v0
	zOnQM9Flh2mqcv9eZtnc9/WcOsNnm5cPIrXsFiOJxM2IeUjC5mpyERmcXuF9L6rh
	eiEXnQ==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujj01hs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 15:18:34 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f1dabc0cceso677037e0c.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 07:18:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797952713; x=1798557513; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FmTrV4xEzweE+Si/rkRoXiuXCbVNTKqMr/7euQHvtW8=;
        b=hMnFatcSiFO+Ar0xuzgkmUMES9HBPQMiGcwzRvkwq7yRCQzsP7MVhg67vwsbV5OMdS
         KZruNYmtTF5BLshZ8Esl7rH7GgMFMXMAEq8rY3YkygL4B+MzYOIcevnz99bjFsz8ywUb
         vPSh664Ei//wQHZRAcsKPvDUK9YKOgtEqM5RtgpblQnv8c2nCYovVijUozcQQY6Px+OH
         N+Uodg9mzJ1kbcBiiHQ297myqQsej6a6MetFUGlwc6vAwOG7wmbsCxOSfhHjlrM6Rj1Z
         x58jO9qjmhJJZSYL2lKkVeQAJW9nGhAbYsMShJX6ZHmg8lnCOQ26wS56/gEsWzJgm19v
         nzfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952713; x=1798557513;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FmTrV4xEzweE+Si/rkRoXiuXCbVNTKqMr/7euQHvtW8=;
        b=n59mCjMOJ0eHarse1MqBYJ2Sgi3Jnb6M3gp/zuc5LinIQoOXa9gLH879jTw2QyPkQy
         GRbOdzBThxLDje1OmxTa6p5fmktH3fhRCsBErnyd/fg9LU87UuVHFwKMYtiES/KvCPh5
         Ucrbozo9ok4imAFjNUW6Hla5bcTbJ5IAJmj+L0P9HQg5nil7Wosb1NC3sIHyeVGvVr4o
         pdm2W9NKWutk2YhgWzs/jdPD1jVlzrAO99XAVZTxW/ruJsJyQOcuOsHUHvO5TmZbbc+n
         sCcQSAbx6yS06qwiqOdYB4ibAv7A7FvZVUa4GD2NEOvM82FXXh4ldnj69T84oFa62k99
         VLDw==
X-Forwarded-Encrypted: i=1; AL+hErEDW2f3SmHsKh3Wo7skFGLyHs50FS/qjqIfZf0t9Dqj1D0AbjQazvMnbOu/Tul7J7NW3lHX5Urb4HghBFCSekOc@lists.infradead.org
X-Gm-Message-State: AB4q+uH0HiVaRqTnasZZc2ZiwoXuSGRnr/bRteYGEjTqyqIxK8wWfjqo
	MFv+IzlstSQTZEV0pvxU9neKl4+MEr8oZCGnRV2o0wpLsalOZrzH5NPQJBaT9vh/tTCqsl7xcNL
	ctQUuNlDjBarwMWvMuXAN+NqufR70Bb+8QLIbONy5wMW8wurNWsnt+8mU55S4VFAS6mrQm56H7l
	zurA==
X-Gm-Gg: AZFdTZevSK52AuaCX4TwTkGmA0s8ewF6lrV1qO8n2sY603ddJqRmZ4Mm+ih49WB/9qe
	nSbAk+4EdOYe0YR6zFLyKjefiMNKsi2Sfqe7cavEpfi2Ic95MESgZrLGQClK6bTN8CH2ypxt6JB
	blMEPth5t+QJa4/sSlpkcZ/9M9zYszPEcjiSgxNP86jJT88CVVuIg5q9TlV7OcGr+q47MnuE2/c
	0e0sSXvnIXVFemO+bDq2oSh3gL1wDCa6YgMleoEdBWc5zrBj3PTbYhwaOoPGhS2BeeUcfy8O3af
	7+M3YHBuxhmgjDZseuvzWpWtHaNWeuYVvRacNtsm5cdGTtxbplQhcsm5TG0DSCXc1uEzUja1p1y
	amQjrHnmMHlyrpY34PPjvGQFWgFH1TM8A2tJh8DX1AZpn5HWKj9qzTmSURmrzTm0sv7wHx2vgRp
	Klhd3OdA==
X-Received: by 2002:a05:6122:d95:b0:5f0:4e69:57ef with SMTP id 71dfb90a1353d-5f1f4bc434cmr841925e0c.8.1797952713344;
        Tue, 22 Dec 2026 07:18:33 -0800 (PST)
X-Received: by 2002:a05:6122:d95:b0:5f0:4e69:57ef with SMTP id 71dfb90a1353d-5f1f4bc434cmr841879e0c.8.1797952712847;
        Tue, 22 Dec 2026 07:18:32 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:69a0:6ab2:3809:175f])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb184sm251412566b.29.2026.12.22.07.18.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:18:25 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 16:18:17 +0100
Subject: [PATCH v2 5/5] dt-bindings: clock: exynos850: Remove unused
 DPU_NR_CLK
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-clk-samsung-nr-clks-v2-5-331151a43e79@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=939;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZbH/cpqYdLFdGFKn79eADaXb2zei03YkCC0/y/vHQss=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKpS/9QFoZQYprO+0TTD7a774BlKalOzRVXq5w
 SyDIk0WKMiJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCayqUvwAKCRDBN2bmhouD
 1wKCEACIH5vKAMeUCVSmCgxFcQilPImSaY52gur5wYm0LfR+plfTc+FpRP+pLFFV4QbVgKoliby
 LbudaOKwucy8yJB/0BCD7MDLrl2wuCy6bUzSYaHlJ4mkb9RR1uMtAgfL7NFxYFuaddM2D7MAgyL
 DKqxJWJa5CRxRmC/t3dD3wtRWqoa3nabOzapBCJpu4g95JY/Frnpvie2B5m8w0peN8d6vh1ZT9N
 a2KBpCOZVHcyCNnGUYIhMmI9OoFvG98ntBmLFG2/eEnhUQjjteq4B8coNKY4gmgLv9ahEtleZPY
 hWQM3jfTGPJpvtj+ucljj7tiToJHWNkotKNojcZwmDhqSpOskrQITizBX2PZ1+kawD4XCPI51Z9
 sJwx+5gOZoGzrjpBNLNFvgfbGY0pgg2ll5+YkMnBrVivXQSqrzrAZ5QBwtCw2XOvdCdhhYlz8g8
 yx/HNs5aZOGt37ehs4kb8onmKXVUy7HPx8JTZwYvIxHwi/toLk3n7Qf2HKghKUS0koPUywgLvHC
 ACT7wV4iW4368CB4igBkFyWxfltVE9hnWSAjpeeSjrhv+3ydGkHvNgKpIyExGpRqrhY7DQo2m+c
 aVp/i24K7RfXPtP4kzRtSd94+Uw7WL5hiSXpbwSA8sn3TtcdIQBcknWMktyWoQD+YkygnFkKwmk
 PAlxbjHUO47gHEw==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Authority-Analysis: v=2.4 cv=O5OsLx9W c=1 sm=1 tr=0 ts=6b2a94ca cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=hD80L64hAAAA:8
 a=EUspDBNiAAAA:8 a=lkzR6bQTH2s1-7fzx6QA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-GUID: H6FHZ0zXscouO8YpTlJoXk9rwyrOyYDe
X-Proofpoint-ORIG-GUID: H6FHZ0zXscouO8YpTlJoXk9rwyrOyYDe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfX6qDUEppq86Y9
 y0+vAAVYFHGYzMg0qJLBNMGsiYsrLciRKgBO/+ihuc/BVwTPQgRWI+W8wLncaNdbz81aBQBYYdC
 5jem2zKm47T1kmPuMNFUgy7acZG6hPk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfX9k7Cf78gXTrP
 dJIBWcYS/2FJ92p/i4YVd3pdV6/S/WWNOO6Rzz4O+aYvZ+sGboY4fQwKfP8MsBLI34IKgIFe+4U
 9hOu0cEBlT0bInmGfbt052JHcEVPwGe6aebhBdhp80eSQJTDxcPyN+rUCBNqqd9ChNKGuNsvPFT
 jUys0Iwj1HmIjoDyWnBBgAiR7UABiAunVuLHe0rxDgPB4/Jml/jaP6g7S3+2sz4Y9vloiqzl+yv
 yPyV69dH1As0nPiqhuxQD/s94U35ak/uO6L0z1nb02v8LA7HycloG5FDWUxH+XC1XEjBkGjkwUg
 1sJCyK2L7qHC0xqxWqWZ8KM/ICjFjPMtkjZf7w4Y/DDV+Py2RNr3kzs1Xabm0MTXKc2F0uCdVlX
 7CCLymlqxZ0SED7dqQR01v2JhapXBPrvwd/c08GnMA8q7GFksNsivgt2JhxbodjLhGQrCxPMAEf
 2COzjo0hqWqDU0oNygA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 suspectscore=0 spamscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220044
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_071835_902024_F9EE2832 
X-CRM114-Status: GOOD (  15.76  )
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

Number of clocks of Exynos850 clock controller was moved from the
bindings to driver code in commit 56d62cd46dee ("clk: samsung:
exynos850: do not define number of clocks in bindings"), but one define
DPU_NR_CLK was left alone.  It is not used anywhere and not needed at
all.

Reviewed-by: Alim Akhtar <alim.akhtar@samsung.com>
Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 include/dt-bindings/clock/exynos850.h | 1 -
 1 file changed, 1 deletion(-)

diff --git a/include/dt-bindings/clock/exynos850.h b/include/dt-bindings/clock/exynos850.h
index 95285589615a..22b054e7307d 100644
--- a/include/dt-bindings/clock/exynos850.h
+++ b/include/dt-bindings/clock/exynos850.h
@@ -390,6 +390,5 @@
 #define CLK_GOUT_DPU_PPMU_PCLK		8
 #define CLK_GOUT_DPU_SMMU_CLK		9
 #define CLK_GOUT_DPU_SYSREG_PCLK	10
-#define DPU_NR_CLK			11
 
 #endif /* _DT_BINDINGS_CLOCK_EXYNOS_850_H */

-- 
2.53.0


