Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16745606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 15:18:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CpwHhUpm;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pJCn5FIn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YB8nBS56
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SVHc8tuTvCSlXshRtL4G5bK4mjXJO2Dk3Z3KKj2dkPg=; b=CpwHhUpmiEzjCS
	YdZ7XMa3s+GyRfbsiIz9wd1kgqxMHgJe0OeM5qzMn9xffeJGw/cEqtXo4e1ObWkWAuOTtlRSGeqR/
	+Vtj1uEHO5bEeX0QxNHQ6rj8q+T0HArDl6WLvRWq5Rh4lwQrk71iwNBFxhG7+tzgMqMKwTFY6WMdc
	RRYM6ZWd2TW9xaiHMVerJAxpuVHt26lYSYrwcbnCKt/avcG95nMzJk/eVtDy77k5vYltqBV/VrCwD
	5LEL7x5UgwLNPsdIQG9SHrOAjBtoI8opYstj+TWxLseEXdoS9S8Fm9PEyt8BokyEN1kzMWi47KVjy
	Ilamjx95swkLsOSI0caw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1dX-0000000AvUj-008l;
	Tue, 22 Dec 2026 15:18:47 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1dG-0000000AvOV-0eY1
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 15:18:32 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELQQZ1303956
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 15:18:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SVHc8tuTvCSlXshRtL4G5bK4mjXJO2Dk3Z3KKj2dkPg=; b=pJCn5FInyXPk04Hw
	h8ACfgzmzEh/VgDJjxstzQ5dF11MklgxxJWRf9QbIgE4drhpZunFBxTHYfcY8rAp
	mOh8V8U07n8E16A7DTs5bB6KRoCcEG2aEPTTXgKeFiD8++he7a9Bb3pNGHayUhNN
	PyZ6+dcViM5Vpo3oDSKvqRUVjHVtDZIiNjTboXspO8fY/cZTINF3hJCAY7X1l0TB
	i1iih/Qp6FER/WsyOkpRH+OpMKFYwuP76luNfyNULzpU4RLuTUGKhXYbDZFPWNzb
	llYYN2NZbZPwAE249x2VuLDSUbRW+qdCfQx/B27P7Nd7oFC+OfbTYMX85iTgCjtw
	Y8Jt6Q==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj5ta5nr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 15:18:29 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f033ea9894so326917e0c.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 07:18:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797952708; x=1798557508; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SVHc8tuTvCSlXshRtL4G5bK4mjXJO2Dk3Z3KKj2dkPg=;
        b=YB8nBS56a/mUGm5msgiWqqi9TQW0vZcLHKb/iwZzc/qY8Pc2sXjQDH992zySz4Xake
         J9PlHto3x+uzOpjoTyJzVPnQFWmSNCBgspA7CAi6pknikVWBPSp7QP1IoZe2ht1nNEqe
         7eDcyOuZZBI5p/TBhGxaV4k7dxnBoyOcUYagfi6nWfPxfIqtR43yIey/gzXTopJ8Ge/Y
         IsjSfO8rPXzUcchfNMZ0kkbOEmFCn1kGjE+ciEzhcnmr4/5DJBlqYGExR2uVUd65lmAj
         IIA3w75pEGGy94C3jVzI0jERaPNwYJL5wg5EgA+W2pFPauFY4+fIBrkaR0jsLbmOw6Ye
         POfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952708; x=1798557508;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SVHc8tuTvCSlXshRtL4G5bK4mjXJO2Dk3Z3KKj2dkPg=;
        b=FJaxr+KwrwRjHOy+ZyWdsYS9WPeqZazbeYeF4RiM6HbOp2dvVHqKgU/8bsCvkljPL2
         pObdsO3QekxLcfYX5rkDAjFxLRG/kYv9bUdSKKOGEJkxt3W8YU0n+niFTm4TploPUAhX
         eT9DD2eJhnAul7Tpanja0jYzK4/KX0Z4FhJsX9UouuNmLd5x5CwAZpHb09bWm29L455v
         5CWikG/+uh3zo4clfbMRTuUBIwhUVwlD0fvr/7L758N5SlfK+8Czwr2yXE55wS/n528P
         +fJQkwjizne5CLpOHnMZywBh4G6wmWcFY01Pc3TrVvUJWg4PCBn43fYQi5XbCy6W+eEw
         3Jwg==
X-Forwarded-Encrypted: i=1; AL+hErHR2FAQmM3sHacG7HGQ6WfYRa9IACItC1W3Zko07mWbTRM0Ww+PHCqAn/1jxYo33a1s1hd0halcjr6tZDehMsgR@lists.infradead.org
X-Gm-Message-State: AB4q+uHiiZZbOKI6yBVybj4y1Q0Q1orBo/DTr4J1l0dbd4xwkuBuVXSt
	BmL0xB98Neh9oFCBSmf9NGuYwOhPCiCRQvQWk1QCDUjF1KzDGB3OFvko7ZNj0zHZ3TpNTPiMVJ/
	u6Ta521BFhS9EvBtMVCEWEAt9qsVNn709duj8HWne2hlNkOj6ujGEQarAENam1D4dtWHqPS67Zo
	mJKA==
X-Gm-Gg: AZFdTZc0QGTydmQkmtflRUsKQvfboN2t1zVzf3s4BDRCldA8qsvKk3cGIwBn8fVlwo6
	TuH1rrpxWj9NHZay1j9nGr/UA/Xb//nIqNNJwXhYdQ9JcnwsUsO33IyXNCzVAj8+xMKdXUGMAvP
	bNlwRihdByiHvIITDRTWXAfcrUVP3i8wSm3Mv9MfcPTWnMwpeb8t/qivMcWzxNywj6zfRLd3SEU
	gE2Nhbx8B1YyyuwtQy2kQu66YB/ONDk7QJHQUzOKaeagqR+ouUMx/W3uWWKx2Ku/hqatGu9gwwA
	ULfGKANgoXfqbY1uRp78RnpdB4H8OgxBKfSbgJULpiF/8FsbeYZHETQN5e9UYnAaKeXbLSj6Igu
	B5dj7ow+oPEnCQpIaOITNc+rlQAfM2Fox4Ym12L0HgUJO8vb3MklAtZuRIq5FviS5gohxYHNkXz
	Og1CgsPQ==
X-Received: by 2002:a05:6122:330e:b0:5f1:d787:ca40 with SMTP id 71dfb90a1353d-5f1f4bc4e0fmr852586e0c.19.1797952708321;
        Tue, 22 Dec 2026 07:18:28 -0800 (PST)
X-Received: by 2002:a05:6122:330e:b0:5f1:d787:ca40 with SMTP id 71dfb90a1353d-5f1f4bc4e0fmr852567e0c.19.1797952707834;
        Tue, 22 Dec 2026 07:18:27 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:69a0:6ab2:3809:175f])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a44039dsm260618166b.10.2026.12.22.07.18.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:18:25 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 16:18:16 +0100
Subject: [PATCH v2 4/5] dt-bindings: clock: samsung,exynos7870-cmu: Remove
 define with number of clocks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-clk-samsung-nr-clks-v2-4-331151a43e79@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2375;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=3U2+09sJzSCOK38ptJnSULSExNvqXZbYb/Ha1zauY5s=;
 b=kA0DAAoBwTdm5oaLg9cByyZiAGsqlL7I5BeFJdm4Ffq07y87Eezj21+iQg+A6nF6NgFASRYk7
 IkCMwQAAQoAHRYhBN3SYig9ERsjO264qME3ZuaGi4PXBQJrKpS+AAoJEME3ZuaGi4PXOEYP/3/T
 MfwoaH3RBvuQ+y/jAQIZqRlrQxI/8oAbW7t1sB5wW00IQvnT1AORg3xQ9DDyIrd7OkxE3DOVC7B
 J0D4TzAmjSrTQ8YbtsQo+q+GyC7fsxoS1N6E8v++EqtG5qfK1xHlz/09b1nTLHvwyTz4qaWUDXD
 W/4ulExvoIPiecQhMOx9mWdldVQROt1/3xM2UYDLAmEGFWZC4VwG5Ba2K9XVT2Sh3C2xPJqTh+f
 7iCjGZoDbw5IMucUopsjBI53YPKrzlww2pN50TWOc34xJQWhhsUM2N3RC0dyZm4MUW2uPfBAUh5
 cgw2F14WW9/vX/wN3rbfLKkw44VcNS4HtVcVMKAXhrcL1toE7MNL29qU5laWq6iueHAjMMtAwV3
 7soJIAMfXq4sbFc3u0PTLlcT+I+j9ec7b2lQIigmRY+SXX7Z3leBkXfnuZ/YU7QjqPuW3DQgVqY
 CJQmB/Kqr0x0mYWR7P19LdqZ2Q0e4UM0HZaeViRZcO0/alEBMk+R9LkemJhVNjwVKlz35U+PYpK
 1r+/5WVveCs1ndyJFHpWwNQMFI0puUh2qPV12iMaSowjAYCW7DdYqoAi156eLfg4082GQtnieC5
 mYxtA3zol9p6wXKgAIYDgcDytBYQtdvCtmHPo1nAO+CvCbh19IADMQAzfeAPN+3AgeW+g5JgQmF
 tbxdL
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Authority-Analysis: v=2.4 cv=XewcX455 c=1 sm=1 tr=0 ts=6b2a94c5 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=40ZadQG_5TSpUFOob3gA:9 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-GUID: aE0VUlr0pFR15m5ZGoRVAB0qJAZbVtfV
X-Proofpoint-ORIG-GUID: aE0VUlr0pFR15m5ZGoRVAB0qJAZbVtfV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfX55uUJR4X9ELR
 hpe9uGSESKxLa3gvfeGb8LgZ7dPy3z4mZrGfQaCHXlZR5x88ye+EyNid/nKAHSPXBeU4sOgBqde
 Md1GXQqWTNGKj1YidhPJlu27ibZXP7U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfXz/HkbuwsIfVH
 WyfQPyQcQRCj2Us5HJ5qkwY7e+BUyZG3/HxryWeFsWPLrp4Q4HmHPKwVXh/f526Xx/g3S20SgZy
 CApyvCrZK935CE1q++8VsihLBsinZshltZr2xhMFkgiONlBovGcJ/vBvKRs8OF+EfQdnASqiTqA
 z5QCXpF4AeFZtXqfjCm+sBYyZelf/NJThl5p4Bc/WvrzlXI37EMiKrO2yVY/1HIQkaZOzNhxsWd
 1mD7C6p+W/I6BBuuCdFbvwQmTKgSTIgBznrpmE7CnwhN/98Ta316SkCwrMs+N9pYTAUnzUwOZq+
 3dxz/F+6oxFEz6w5K4UZvmdLdRUhhABBlly2hkMD6e7jZLpR01tlqy8jrOjr/XGLnlx3GGIyhk5
 EMi0OB1pXH13Yhp68HIG+QBO8KP1uHfbWl5bmwBuQONN709LW/0LaRaIoQxkqEP++UqNXVYV7iq
 yRVgi5eJZWgZE0YSfyw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 clxscore=1015 malwarescore=0
 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220044
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_071830_333229_9B2228BB 
X-CRM114-Status: GOOD (  15.14  )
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
 include/dt-bindings/clock/samsung,exynos7870-cmu.h | 7 -------
 1 file changed, 7 deletions(-)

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


