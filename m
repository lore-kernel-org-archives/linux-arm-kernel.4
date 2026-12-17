Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 706EC606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 10:05:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qRxOvC2m;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NZr9aTRX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ju5t0Ixz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=; b=qRxOvC2msOwGAH
	dMthy/AJv8zgu7r2E2fa/sINzyEnUsm+kgtz8BJq8dVTLFGtmrjY9PqGDikexZb4vv0+PZ+wPZhto
	WPGk74HVjB5vmAxC+NZOsHhN1W7oz3r/cies19WHZe91x+vASrUEWCMK3JV7hN/4r/G4ELLwpENHo
	V5blG1DuhyzJ9QsV2gm54R3LWdetpivmkahD8r46zGSw3P1UmU8Klwb5t8xpwhhw99IwFn0UWSTh3
	sk/TnJtHz8L3tAdkTQc2May/aJLIVxKAQEJGZkfWovk1miGCD/lWeW3xPlTatq1mXjqkjuj898g1F
	yitWhH7vjZAQpHr5Bb1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8MM-0000000GN15-0mkd;
	Thu, 17 Dec 2026 10:05:14 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8M2-0000000GMpK-4Ap3
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 10:05:06 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH9iSjX3859877
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:04:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=; b=NZr9aTRX9qwbeSUf
	Cm4Pi/O1o/qRf3niKyVgFWbnfEH66oyaGRZXBk5l+BMFzXIMZ12IgOkZ3rw9W9m4
	/3olp2bAX/2LwOTQdbydVgcpJpVbggVTO765+NOsqJX/JGMFnkXMsxDVDVLi6atc
	ptTl5Pm/YCuTcYqIJToxKgeT8VbhZiUI3lvmiG7hxySamZmvEG3mAO7PZzOxxVpV
	/H1GWHABNOaMwuksT8UXrhRn7l0JTzGiInRDwV7gVE1JuZl1Ie0vvz1BYi95GUAq
	voYLC54e53aW+7Z1UMlpqwvnHMfLK8EvKfkBes/yHHcsRkpv+CPh0MvaslZPQbdk
	W9ZyKA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce83cg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:04:54 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f531930252so8299935ad.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 02:04:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797501893; x=1798106693; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=;
        b=Ju5t0IxzOXUde2wUxREIYCS29qiU9u5G9gxH+PoOzkW3OMO+PvJPxD9WOAZIJolV3K
         v4PVa5ZN5WzjNC8YKXaLWHs3eXIP4+QZj7GbiIR//aKyrCcASq00SszNfeYP8Uycjz0s
         VnDktwCDMdcE+w6CZ7Kq8pw5l5zFKKQTX5KKUHESbjuxDH1ERdZRrS0PKUOi73oZQi8i
         fh/0H1uTOvZMvwvHOnGsqwtYpTTkt+jLKxYK+i83NP0cvpKEQ47sJ1zXy++ssYF2v8Pf
         ro7ZSxIzEqBaL/L4QmVqAXYJyYEOErA02Fr7ps7boOQmeBWQMMdeBJXGxxgN1zinodTk
         /mMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501893; x=1798106693;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=;
        b=mpNXjSf4PJ4DV5s+n2n3ugq30M11le5eyQp7oSMpY2QdNhs0ik/D1uhNwWhki27XB4
         v7OvQV510R8bQyEA5h1L2O2+lKaLroKHxzlHM3I2ew6VBi4fPcR2Efzql9on7Vm+tYe7
         myYFrXAAo0tojw7g/YfM4uZFFNBuevVMOHb2b3uWBPrV50vd5kFgQa1NWy7t3yblM76U
         hKNki2XUyCVAzDgocSQL7FUT4WeHd/EO4o0XCmw8pfFxms9113PTVV73R31Am5tSm6tB
         gOWPl7VRJsbyoS0JbUYAUS5+SSvhDMf3nQmoF7/GGxTeLZBxnyZC/T4YcSFeFeyZavui
         9UWw==
X-Forwarded-Encrypted: i=1; AL+hErFhOLMS4xIc2FJ0DC7/roRkRwmatEAf54zdMMRRNN2MZv7yTWA6l1xmDu4zlAW56MwYwl2BKq6pNb3U05+F+5dZ@lists.infradead.org
X-Gm-Message-State: AB4q+uGaRqs+Uf+rV1rTNyHQswaJkJ+gT6DuYzwyNJPmA6FZWdCDVFtJ
	ZTIUKYWda/8elfXBHjD8F34wPk5uMYFET5rK7b06FI/d/Jxco+f35PBRvqIAGE1upyQEuZynufR
	WeYaDshbiK3zwqwI/UHxn9EU7LTtAVDH/RUD//+i8YargQSlAIWtZwCU58IX1Ws1RY+IFk4ed1o
	BvdA==
X-Gm-Gg: AZFdTZffS4KhN4Yn6a64kbKfz7jnBanEvgFWREsnFe2iqQdhvKMmGrvsEoq46iVotV5
	2JJceH4/dWLQ8KKkEKYzkKV99pw1nSLRkUTS4sH/oX6X2G+b3sqdomjJ4qe6vbEuyuH2/PfG+Rk
	JykcXfUJTMgKlROqz98sBDGcXC4dIJTKPFqJpvO7zr9uNyl1v0diI6+WvBycpG96h8VU7/aSZTx
	LSd7wxmzhPa8r+1Rrao9SWJA+MX3yyOh5nC/ScB6u3YWRc4zzrfVNaWkJcBAwHx10qmIo8HE8jz
	LtJ/5jJ+ge2ITvAsJRSU477gJKYLBsGdoGdt5jts/BGAu7eNM1+YYCKIufK+eydvaO6IajoM2It
	pjyRN3bK51G2HzJMLaPD0gIpFKMND4fPE6GIzer9unbzIEyF3P6RD8gSJ68shd4JsouKtsGLy2X
	7X6DzW3IWjgzFE29mYj4GaqhQhUNsi4/wWlQuuMyQAfU4pdKFFzA==
X-Received: by 2002:a17:902:cccb:b0:2f1:906c:23af with SMTP id d9443c01a7336-2f548eb797dmr13422665ad.43.1797501893040;
        Thu, 17 Dec 2026 02:04:53 -0800 (PST)
X-Received: by 2002:a17:902:cccb:b0:2f1:906c:23af with SMTP id d9443c01a7336-2f548eb797dmr13422335ad.43.1797501892576;
        Thu, 17 Dec 2026 02:04:52 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e3e88sm71826335ad.9.2026.12.17.02.04.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:04:51 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:03:31 +0800
Subject: [PATCH v27 8/8] arm64: dts: qcom: lemans: add interrupts to CTCU
 device
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-enable-byte-cntr-for-ctcu-v27-8-a74e60dc9011@oss.qualcomm.com>
References: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
In-Reply-To: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Jie Gan <jie.gan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797501832; l=769;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=H7DVeAEbHtXjXTSFqCLHvC7U2tJyZH+fovXbYP6ztKU=;
 b=CMA70WN+5kRZHm3vyCEqQg2LJBfh4i0YNiSoy1/jQixfP3aZDRd2F0PlqGeeGwxkq7fC2OnPj
 JwPSeli/HPuBVVVCPeBF+5c+z2UabMfFGgbULuoTzl1S6YgG6MHsf7x
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23b3c6 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=gBkj9RZkAcI1HbXH1KoA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: lOA-PyWY3uY_5zBp-XM_OhBDRnZBYa4g
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfXyhS2b0xEWxg+
 ze1SyEzSaExGeMZwPQQNvqrXpLzKFMEDqeh2X1BGvj1+rP9Hx1o5UYFVQTKdJvNxmL2hWs/6xqD
 hnGY03PIS7X5iJTWMhVa3FGcZn3qO/k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfX+4wNw9j4tfK5
 vUs3iWKRccYMesCfDrkRtzJhy9OvKFWuXPil5ZYnJ+ITnbeBMxhR33zJGYFV1NJkmNxYCR0uwKt
 DRPziRURCAV3KgOEJecnWXGrbh9eLwQvZZNgcPwopcIsx7MHhL8c8v54mVtNyYtVZdfd46adJXP
 4kqNqiLRUVuNK34phsFykrgGWQBz91X7ALNL6g3JwdpTk17NMQOAbzU1D1UCiN5R3e0i83lEK7o
 YSlHJFXCPYMGbGXBt4ay5ZAuqRg5jOCiniBD5tDCl1L9FiOAo8quc8iAIpYZ1LP8u8cG/eFSR9r
 5apqm8WkjIYqX+tcvlToh+57L2gAADuP+7szks+y9dCpQMA9YRilG5iSKGCckuL8WCGzLX6YXQB
 xl0QuML/BSLKUPr+JUL1nCpGA7oYY/VcCIPBcyIbJCYTidNmP0JbfkuiNsZc3i/GbD9IVm+GYXG
 XqPeXstynDbDChwbs1w==
X-Proofpoint-GUID: lOA-PyWY3uY_5zBp-XM_OhBDRnZBYa4g
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_020455_188382_1230FEBA 
X-CRM114-Status: GOOD (  11.87  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add interrupts to enable byte-cntr function for TMC ETR devices.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index 4e1755a7f2cd..0f2c4879b4f8 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -1771,6 +1771,9 @@ ctcu@4001000 {
 			clocks = <&aoss_qmp>;
 			clock-names = "apb";
 
+			interrupts = <GIC_SPI 270 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 262 IRQ_TYPE_EDGE_RISING>;
+
 			in-ports {
 				#address-cells = <1>;
 				#size-cells = <0>;

-- 
2.34.1


