Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D559C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 09:06:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4OjO1Z62;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nI0lNKWZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I4chD3SV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=CRsQGrOIW08Ux4pbLwuMcbT7Hd8+VD1j9vmi/SmGzco=; b=4OjO1Z62vIcGrveeprMaqqrpWx
	vcyUMPdifZm98U+d9U6OL+PlAI7Cjpc0M/Q5zwJHm7L46bG9eKR9utYe3HpavQ0z/t0Bun5ZvvLGY
	zi6P2xYhplfdspT1qp6L2zGFMI/VQ8OVuLY3lc1c6fe0oXHj0ml9zyFTb0a3jBaYeaRjSFcRoHKEi
	aLLsx6gDT1gPTz4LIF4I6RaGyE6ZS2qZatNbC0VG2YriDR6dsaTJHwEEyjTzyQMQ2MPbPb4eTVTA+
	pWPhzcHurK5fio9wuFus47Syi4GCoEXhIbE9ZkeAYczPxZ8X+kOKb8B1d9L/X0Fj3pMnZ+H7v886J
	91AVtuQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh1G3-0000000GANs-31hs;
	Fri, 25 Dec 2026 09:06:39 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh1G0-0000000GANX-0eUG
	for linux-arm-kernel@lists.infradead.org;
	Fri, 25 Dec 2026 09:06:37 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP86HxD037073
	for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 09:06:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=CRsQGrOIW08Ux4pbLwuMcbT7Hd8+VD1j9vm
	i/SmGzco=; b=nI0lNKWZ/aXh/zk24NivFXiTLuQ4SuoyL3eL6mWx1ZWhECKJvjC
	Ke1oABz0ipdVk9eaeO7cic3Dbjqyo1HC9R9sPY8wIwCIROdnFC5KReERydbnR59r
	QMdlP+o2whjhHQohhtG+zCnVsmD9yACSQ77FDe3Xv6j/fO3fUT7BnqMcrZO9zpti
	NbeuNsoZ/PBVKiqObh5GA3dp3sc1vmBePC3DnB3uKVd5svkn7lCLpwoZk6Rw4cfa
	BuI4lYnDRvDkUMXKywmSxnPhrPk7qAyTvtIWEkAJBl3VwOwxIwDxmckUhYycDv5b
	0cq5HcrTGocLlz6T/GBqsD/wdE4pIPafhZQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js278avts-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 09:06:34 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949b0d3232fso512962385a.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 01:06:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798189594; x=1798794394; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CRsQGrOIW08Ux4pbLwuMcbT7Hd8+VD1j9vmi/SmGzco=;
        b=I4chD3SVGiLuSosaygsOBAQxH67kAT8/Ldv3CQ7GnciQ4XDZ1zPOzzHQUjLhkHi4Oo
         XwMFBvD+yT3T33gZXlQR8rQb1KX2ZqnO3R4ON4Uvf5B29SzaQSaYIanMProxS1wfycyN
         mf/nCJZh1mD84cwo6ip5a0tEbmOWbAheYJBcLE3zoN0KiXJ28dPsvLT9RmidSMYSomMN
         dpBsGbtfrSp+J4NsTl3AkdPQU+cZgXwptlRHp/r/BqGRGKuED+qGfSw57vNSmzg/hlh5
         00WxoozWZglN8HllPUyR9vGeaxaVMEukIFKfY8PFUWWLSViGXXgV9m9n2j4LlZXQNcWX
         rcPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798189594; x=1798794394;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CRsQGrOIW08Ux4pbLwuMcbT7Hd8+VD1j9vmi/SmGzco=;
        b=CQ92/5x/HUal8WdYxGoWz7BKfSglOuc5hstQkizC5D66+zzLk8ye/vacVUBTbwc6nI
         WIPgJvNXyF5gwppsURhxhvr4lmbqOe3e7+A4jP33lwIBn23OPwyUG3YX2xS9mMCWhlWN
         nqf4BZJXxpufZMbqD39DqghiZuIauTMg0yLfdajGiXlw9bVge1VnkttNPC1L7ZzNoNFr
         nOWWSxxwNYIBlpgsOTaGObqKbqXm3B8cGGEqYsn5ta9xlyOy+BcL8O/z86mLn/ZDyFMm
         wvX9RHJhobQtVA49Sv7qHMAXBjPNoru7TUIdtkzReRVJrStO0w0cPs/4QpD1zWm8s4FG
         SXKw==
X-Forwarded-Encrypted: i=1; AL+hErGPQrfAcWMBpUcfImSbjRdIZBhB6WOLUzj8gkN7wHwW64J/sbRKm0Vhx8g74xyp9CqqAjyMbhJRyXgOI1yx/EmH@lists.infradead.org
X-Gm-Message-State: AB4q+uHqEh3L+GEXnfK4iqvyzAxh4HX70A94JaVEf0it0idvUXtvCmze
	8c+Q/00wACDX1wIIX5rWhKx0Sw1Bs22Jw+1jdKThVwjc9w8GP67Bkt86LqN1tIGogQoQHg4294R
	658Zgg3ojQfoNtMb8Y0soeLkuu8r56jma/5exf3o/AI+FNUZYrERwv8uVLCUnn/J5NaIZL8GRGe
	cXzw==
X-Gm-Gg: AZFdTZcywDKVCmXykXUohDzyhjU8RwMKGCFU9qUeFe18xpZ+aJa4j3g2+WmfIw6Yg2p
	NTe0w64mPg5L1xBSVsMUXZEd5ehXRjUUyMD3iky2xyOYaCtNg2om2iG2hvXLe8G73lubvywBSxi
	7Tltf6rPvHTbh400vQ4+n2vgOWpItpCI2MbLhBPm5Uqf6SSK/vjr4/QBDbkGbWUwgf1M7T4Zms5
	23VVXUUQqsYkwe3Z7rjmfjJ58NCAdPz65Uh5BV9xKkjSCH1Wzba5KV+LHiKke3kdqANANOzZFS9
	nfpZUep+1pigle+9X446d9+SzyWBCO91AkyMRBBSSqVbkXJIYWusCP/0+bkvzLJCEcxRWznofXG
	g1fuhJcho4psuJTdIhn63uTTB1kNKywjfECfutv33jefaLAUc1YF2Q+8htUUogTg93cq6AMcADx
	ZNoBgIrS64VW/V5FncUIqw08iMPM6f4nGbaGU=
X-Received: by 2002:a05:620a:258f:b0:949:94ff:9967 with SMTP id af79cd13be357-9562c000a09mr1902377785a.82.1798189593954;
        Fri, 25 Dec 2026 01:06:33 -0800 (PST)
X-Received: by 2002:a05:620a:258f:b0:949:94ff:9967 with SMTP id af79cd13be357-9562c000a09mr1902373885a.82.1798189593470;
        Fri, 25 Dec 2026 01:06:33 -0800 (PST)
Received: from quoll.NAT.warszawa.vectranet.pl ([2a02:2a40:7e76:200:8f25:f83e:5cd0:769a])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3312sm526815866b.42.2026.12.25.01.06.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:06:31 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        linux-arm-kernel@lists.infradead.org,
        linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH] dt-bindings: arm: samsung: Document preferred naming convention for compatibles
Date: Fri, 25 Dec 2026 10:06:25 +0100
Message-ID: <20261225090624.37619-2-krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1857; i=krzysztof.kozlowski@oss.qualcomm.com;
 h=from:subject; bh=fIK9OSXdJH03+X8tHcRDnBbP46Zh0QoHyJu6ytG0j6U=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrLjIQzSkJ9D+GGEl3MW6cuXlf1T9Od7q3rGN9r
 fHstvbF882JAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCay4yEAAKCRDBN2bmhouD
 172RD/97r+L7harejH+gzy+NBZ6SP8+EzjZ9cOir7JoSNUfIf7KpH8VMwoKI8X6HhNnIl6GAOjp
 YI1PPz8on7xPLB7xDMHVv6AnErFlxjVxZns1uxd7xah36TCCy2p4suF6PfTnQlrNlIxOSwF6WiK
 CFrpE7S4ncGcQ4p6Qq60/HDBlIFTHeI2CC7r3m1GhlMw1aKsxS7v4yf7hxme+MoM1hCCztvhAnp
 CpqC3FJBMeY3bEwmmVVR3W1+TLqoVUpZM7H/IwnZbhWpi2Fbjh1bnKmSo+cTyqFCRUBkZZT7MB+
 7KZ3mRwCgW1fWgfoO2wfpalOF31m+bhjxfhvHF31EoXe6nXT1kKLibcpdnV4h2SW79lSAfPMez8
 TYPYci9JAb51k3EbRL/TDNsgqnYzkuXmnve9ZHKWBzHuCIyjhBsnCnFGOE8CpY+tsiZXxCpQYUY
 a9FWJA7iEZbmV6Xnw0iIZHMo/qo2Lk1SgmWE4Q5GhcPhSIgzKCbLewWUoowJ1Uv+zrqZQchh3WO
 sunyT/4gaHqzRlKUP0HbhIDBwpj7yYT0TekgYc0VbHpDY8fOa+jbGrCGaGX9YRaGuSR16/SNnAz
 Oa+hmzbIi/iY0fovsIR8rxX1FXp1bpyUAs6pz9jVMRCoTq3ZtGnp4as/Xi4WRN4X8oVm9FcO2qY uV161HwaNAGT47A==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp; fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAzNiBTYWx0ZWRfX9ck522WKO4/h
 VAZhcGz3g8Rxx4/NMbKkZO5qHogyFgUJKYAa+3mC+ycVvMzNBCnp9WBc7WJaCASxuy6quufdh26
 qeF8qJA1gFLI1Y0+5n9PrrdntsbKTUlxBVHEJ8ciqT5ooRvjkDZGRXaX8GVXQpNqI7m0iwa4Fia
 W1BLJLQApvXokbBu+bgGzg2Cswfu9QkzkXMUYVpM+W7g3dBODtx485k4AC+Ic/PvQkBI3+Z84Vi
 PYG8ggONPm1tFpQMoK2+Xus/bpn4XRJ+dHR0NfxtJIfGkQ3q58IWC2M4RGL8G/AjL6/+bj/+zeP
 ES2pzqtOlutkKIL8r+0xCYWwW8jZ/jFHM4+K3ZKxTD5C8gJd4FlFqW+aWsscSGhTYWBmM2PYFYt
 PmFmeRejwv4IojpdvYNQjag0Jt9iX3Off6M3J43En+jGGx3SP1zKKajomiDRcIZobxoLeowgdl1
 YzVrx1ApcI9rzDWfJtQ==
X-Authority-Analysis: v=2.4 cv=FP6OVOos c=1 sm=1 tr=0 ts=6b2e321a cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=eXzIMewI1v87hcfJOacA:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAzNiBTYWx0ZWRfXzPVJ1k0Fij5P
 y71bo12fQZGGP44l8pJplwjbVcwWC758hf2cgCh4DNYTcq0Lks2yf6raiqbjPHibvMIcdwQWMb2
 TISlP/sVyX7sNpY08zGpon1DmF1W+5o=
X-Proofpoint-ORIG-GUID: tJOdoN-91otnPrJiQA0Za3otQr4EoORt
X-Proofpoint-GUID: tJOdoN-91otnPrJiQA0Za3otQr4EoORt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 bulkscore=0 adultscore=0
 suspectscore=0 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250036
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_010636_330914_C48E0B53 
X-CRM114-Status: GOOD (  11.39  )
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

Samsung changed naming of Exynos chips around 2020 and SoCs released after
that have marketing name which does not match product ID register in
ChipID.  A few chipsets were accepted with such marketing name for the
compatible (e.g. Exynos850 reporting S5E3830), however preference for
new devices being upstreamed is to use compatible derived from the
product ID.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

---

We had different opinions and different choices recently. See also
discussion at:
https://lore.kernel.org/all/CADrjBPp+fyNoPdix6=Wp4cDCRFq2Mui8NS6WENejcHn+H1M-jA@mail.gmail.com/

Latest accepted SoC was by product ID name Exynos8855 (marketing:
Exynos1580), so shall we continue this?

Currently upstreamed is:
https://lore.kernel.org/all/179818892435.33409.7695376578219695679.b4-reply@b4/
---
 .../devicetree/bindings/arm/samsung/samsung-boards.yaml    | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/samsung/samsung-boards.yaml b/Documentation/devicetree/bindings/arm/samsung/samsung-boards.yaml
index 40ccfa7fa0ba..0273e6156f0e 100644
--- a/Documentation/devicetree/bindings/arm/samsung/samsung-boards.yaml
+++ b/Documentation/devicetree/bindings/arm/samsung/samsung-boards.yaml
@@ -9,6 +9,13 @@ title: Samsung Exynos and S5P SoC based boards
 maintainers:
   - Krzysztof Kozlowski <krzk@kernel.org>
 
+description:
+  Samsung changed naming of Exynos chips around 2020 and SoCs released after
+  that have marketing name which does not match product ID register in ChipID.
+  A few chipsets were accepted with such marketing name for the compatible,
+  however preference for new devices being upstreamed is to use compatible
+  derived from the product ID.
+
 properties:
   $nodename:
     const: '/'
-- 
2.53.0


