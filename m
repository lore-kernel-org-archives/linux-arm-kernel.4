Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53137606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 21:26:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TweNAntl;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lFzMTmW0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XjdpYenl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=S2f9nzSGSMkgXMD7aT+3ZiqJGDSrpQx4yt0sBz5choA=; b=TweNAntlX35+ysX++ohwafTsEM
	IbItSMiHReXSiHz+HzIjCYi0n7alIvEjKshRazBG5Hs6yeAE9SqdZVCf9JtjcvXLmauiUSc38Tb3t
	8Q6rZeRtCM7+tFAC5rAMh3c7wtvFugITGeShXIqrD+KPPJmRmbdKk8jEuCu3C5GCFT6KyWj9usX6M
	JCiU2NpHhIp8GmWOCGISIJ0LEzLCaMT05jtMdNm3/FtLOm9jT9EmimONJG5PqSqugFH9Giyy66xjq
	dj6/44bWwv4REevMGKAFBZCVPMSXBoyX3aCGUpDgFoYOSt2h3x8AnHubHSBAuzs0vSFL7UiSSW9CC
	F7fj2nog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZEJJ-0000000G0k0-38Oe;
	Thu, 03 Dec 2026 21:25:55 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZEJH-0000000G0jU-1Dvm
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 21:25:48 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3L6mw12564009
	for <linux-arm-kernel@lists.infradead.org>; Thu, 3 Dec 2026 21:25:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=S2f9nzSGSMkgXMD7aT+3Zi
	qJGDSrpQx4yt0sBz5choA=; b=lFzMTmW0vajbud/vt3mnjgxbwHkuzV88PgEoYj
	tGOORJxJw/5ljy988eQOabbpfliBfVkSNrCSHUwZA2BKouaro4sl4ntPx7/W6C5L
	WWuVv39kHiwVVeuyD20hsbFDMnDu8N0N3gLyRhrC8p6n981W9AGrAt3g6GFFfgjw
	9OXiAtbJZkLNVLzS9aTekSHCdez1IwOtb0wSk53AKiTHZ/aXa69M/lY0xJ8JXSIq
	e28iRIAGGdyChII0Tb/kBwyYk5SAuGddULBDXFghHYP2x7UT1Bh3lldV5vFaUCX6
	gEXfwdsa8wD0bXprneDZgeelczdgCdTkPAXUXd6y6bqrvehg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg2501xn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 21:25:45 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2eba20719so84542137.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 13:25:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796333145; x=1796937945; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=S2f9nzSGSMkgXMD7aT+3ZiqJGDSrpQx4yt0sBz5choA=;
        b=XjdpYenlF0jg22oeXxuhzcKztzHrRHKXKH3CbEi7qoC5QR2rUZHkoCncMLpyDGaRGM
         hrHXlau1p88D3r5ujOQoSwBGkV/xMw7QvZgIo0WLN+RdENTe6WDABFM4kNXj3kJ0Lh9B
         AoWN8oqBA1mWAUs6IBmWj2YuloiQl2SKFjNz9tO0+QwAkEk/TkmcFxoPkPGCQE8ClMH/
         iacVtXDAqEjwqK7hO90iuBDbhB1BouferSHvcrmQuOCK+Fh4o9vrvdTZ9parlM1cYXCE
         PH3cIgKEw/2dp2WEb9BWzyA/lFUdkx0AmBhC9vt9C1rEcRDDsKr0YxkjkFxZqvqlU8Ai
         XzaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796333145; x=1796937945;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=S2f9nzSGSMkgXMD7aT+3ZiqJGDSrpQx4yt0sBz5choA=;
        b=z2t03Vg40m3kh/6W22MDW30nHhr2jbzQhkduF2w7xZ8GYVgNfwAhSv2Dd1pJqTn8AI
         7BesD/4V1GOkmFJGhhxwJwWsp56Ly6zEJThquwH+PaauHQ3qK9pO2lkbQ1Qgv2NDvy2/
         9P45tyemxq7XUTG4xwJjwJritlDkqUGY5T47d3QsOFXPYicU3Nfw3kX1RTZuhyDkwfZj
         i9kCVnkeVPpKkmqVz3/H2pxpuhD5GV9KuBUx0tLyLaWr4VnvRWMEyAqGXqf9iXFbcmTA
         fWROCzMChIPCUP+SNVRlZwLx22uQtWlYjkGhxOHTeUxcvjrdcscquk1+0iB4+lnoo5V3
         HFXw==
X-Forwarded-Encrypted: i=1; AL+hErFmdDtYIIaYWw1SxYEaGpt2TmTEA8BBKnqd/A0hRKrTegahJALgAqH4anC1384CvSkx+3VtKRsJE68z+Yn+dbOE@lists.infradead.org
X-Gm-Message-State: APuU4Z/gl7jtfU8PVAV+fL+aue0claoK+nOtgiaAKij8ZgnN1zLc5K5z
	rePAGFRFco0TGpGnrFEWFYZ3dHGbRl8/xlu+Vauvx8JK/HRn9QBr5QKTZsFwlGD3kjZjLUhi1eM
	KqkmrHNbbgUsQq00OVxtVpF3l7MDwjy9+JiAwC80O9RITeuZ2I/Sf38YkzOFmtzB5K36PePQssW
	bpQQ==
X-Gm-Gg: AZFdTZf8PJoGZKJ/lmDbQ3OBxiKi0IEDfDm/8kh3ppZSmJcmQuNVn40wDvFWwYvIOOu
	eMoS6NkVyhze1T/bHQpxmtfRLetNoh8rrE9wSVmF5xcJO4QO4KSwWWb/AdKpUqQrOZ5F1KknzMW
	FIIh8NqtYGwGY4Dgr9CyOix5c1sXq+CrNRQuEPkvYGhmylU5eGq8KJfEUhBrIEbAwsGxEc1R1gM
	TPY8bDSvfq2Ld1Hbe+6ML3EOftbPXoJDZMqkKPSZZUYJuuW09w4yFTe4yaM98mnbgou08DXlWj/
	e4LQkzN/+IfiW9ne/Dl/O2eyTYgYpWgVwzD9VApdR4CzkD1iFzaN6In2QXGK8KkTG5vTGqURMgL
	ZYou0DnnKf0k9TGSySoKiefOMpf8AzLdGQOnB10IC3HMfRrK4WFtH+d9QzQ==
X-Received: by 2002:a05:6102:5813:b0:7b2:508e:3d57 with SMTP id ada2fe7eead31-7d72b3688c2mr30160757137.4.1796333144830;
        Thu, 03 Dec 2026 13:25:44 -0800 (PST)
X-Received: by 2002:a05:6102:5813:b0:7b2:508e:3d57 with SMTP id ada2fe7eead31-7d72b3688c2mr30160726137.4.1796333144200;
        Thu, 03 Dec 2026 13:25:44 -0800 (PST)
Received: from [127.0.1.1] ([86.121.170.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm1383440f8f.43.2026.12.03.13.25.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 13:25:43 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 23:25:26 +0200
Subject: [PATCH] ARM: dts: allwinner: nanopi-neo-air: Add LPO clock to WiFi
 pwrseq
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-arm-dts-nanopi-neo-air-wifi-lpo-v1-1-e768313a9e9e@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3NQQrCMBBG4auUWfvDNJUqXkVcpM1UB3QSJqJC6
 d0bXH6b91aq4iqVLt1KLh+tmq2hP3Q0P6LdBZqaKXAY+8ADor+Q3hUWLReFSUZUx1cXxbNkpOk
 8Hiee+RSYWqW4LPr7H663bdsBGLhtmXEAAAA=
X-Change-ID: 20261203-arm-dts-nanopi-neo-air-wifi-lpo-db864b0c0720
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland <samuel@sholland.org>,
        Maxime Ripard <mripard@kernel.org>, Martin Kelly <mkelly@xevo.com>,
        Jelle van der Waa <jelle@vdwaa.nl>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-sunxi@lists.linux.dev, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1907;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=9HtrGrcrTJInwtOsHCSklhENHjFgPeCtjUTaAOPP+5o=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrEd5VlqPya+dT6NaxkAB62UOhzkJMZUiHCppdE
 UzqxtCu+mGJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxHeVQAKCRAbX0TJAJUV
 VkjIEACstXKstnH5rdvEJeURBbBf7V7lSjokLbIpSlk2D/tm4NglxCVHGkNL2xyMrqtRJoO8fh/
 DEGQZgwnxKj/Yj/Pczmmb27qLWPPD5UIEq+u2AGwytZwC2jUDbe+H6cYyWLq4y56UpahXamno6U
 o0QOGAJXUDKR8QgswVSo51DWsXSCiKIuN26YqGtTnWlZU9mNRKZJggLAZTw8JepJFHmMoIjh9wn
 UTZNhOaLv9tGS4h2fffH2qO/3Xt5eFTkAVFqlzTHsMgSH4LN4aapXpuWg0x9k4cI3DjaeI1VJPg
 GtKUrmJrJJ1DnFsSCEYGOvNGdB8Mu2rW2qts46Eejjr3qo0G0vRgkvO1rSqFGTaCTaDPSTsglek
 41Hmic0ssZ/Ec0eC7BSosuVGH3sWGCL2Am1rnG8UPjl9z+7IFzT/cLrECglWRJ4ZDul8gqb1qzN
 Fk55Ca94VDDvgg6SolMjUzT16ZLN2R49O5t2YBCzCDDiT8pWTtMkRDntT++WOWPEvzBFVICLjie
 RVDibOyV2kxRCNMUq3IMQqxYqzbZ/oblAp1LHGjpNUQfQAegkGSqBtfnWAkrgA/zRQpJR89+a5X
 /+NXvE9ejaQOYm00IUN467LhMOz59ITgMxaXGnTneQRY2y1MuSB59wKQyKg2URYx59kB1Swy2BW
 nYQF/BZJ7FQaeEg==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4NSBTYWx0ZWRfXyLZ0KtnxIwyi
 3VGN6COweTXkjk2gfNxn8Y+Rd5INftPe86NSHHcxcC7M0Gp4Dfr5GXWqUg5i4Y89E94x0kf/hN4
 8MRajSLjgR6kTBoZ6Iwe04C+TfIOmV0=
X-Authority-Analysis: v=2.4 cv=Z655j3RA c=1 sm=1 tr=0 ts=6b11de59 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=bG8cwxxhOAmPmBb1SQcX1Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=DdMHk8KXRaCAtrCsSC8A:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-ORIG-GUID: nRhV1Jh77OpJ38mlWvPkNF0MY2yPAPVm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4NSBTYWx0ZWRfX4/lBPvaruHGh
 GQ3RF5DX8gPyMWhuNERlTFzf3+d1UiLBDUFvBpDix1G/x3mY9XbDC2V84vGnmGPp7Gq5rtQ1nmg
 56oZCBVPCDHqd1b0qr461MnT6GNtRUHRwzuU0rtTnpA9F+nyhO1Vg9yWYHyjXIDSR5yYJLzAfUN
 /m9QTTKCPn5bNsHjccqFse0n0346IBb0KgTSzab1r8OxLVr/sQw8Sjqnmy6hNi/mLlUfkROBHEG
 IgrCOsx99OriqD666sMB+JwNH3uddcqTEZTSDpqjlVgTsYu9jQ1KPKSAwm0XruBMYDMlHKLTh/x
 jk5rBmiDKoFlDNhyJa3XKzWgYcPnL+kH0fEt1/JMXeBk5q9c3vNwRNutHCG8FNimr05YFSi8+j3
 4JrTWzWK4GQfYj1RMLdVug/NGwVRDZ+ddyN4jwHUWJbxqiX3cZPOI6xc7DO1yBQ+uOWv7ZIrYjs
 pmjXzAqqCQVBCTd1DQw==
X-Proofpoint-GUID: nRhV1Jh77OpJ38mlWvPkNF0MY2yPAPVm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 clxscore=1015 suspectscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612030085
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_132547_485094_DF15384E 
X-CRM114-Status: GOOD (  16.75  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The AP6212 module on the NanoPi NEO Air needs the 32.768 kHz LPO clock,
which comes from the RTC clock fanout (CLK_OSC32K_FANOUT). That clock is
currently only referenced by the Bluetooth node on UART3, so nothing
enables it when brcmfmac probes the SDIO function. The WiFi probe then
fails with:

  brcmfmac: brcmf_sdio_htclk: HT Avail timeout (1000000): clkctl 0x50

and no wlan interface shows up, since the Bluetooth driver only enables
the shared clock later on.

Describe the clock as the pwrseq ext_clock, as is already done for the
same module on the NanoPi Duo2, so the clock is enabled before the
chip is taken out of reset.

Fixes: 88c23c05ef18 ("ARM: dts: nanopi-neo-air: Add WiFi / eMMC")
Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
WiFi on the NanoPi NEO Air does not come up with mainline, because the
LPO clock needed by the AP6212 is only enabled by the Bluetooth driver,
after brcmfmac has already given up. Add the clock to the WiFi pwrseq.

Tested on a NanoPi NEO Air with v7.4-rc5 (multi_v7_defconfig): wlan0
comes up and associates, Bluetooth still works.
---
 arch/arm/boot/dts/allwinner/sun8i-h3-nanopi-neo-air.dts | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm/boot/dts/allwinner/sun8i-h3-nanopi-neo-air.dts b/arch/arm/boot/dts/allwinner/sun8i-h3-nanopi-neo-air.dts
index 9a2742363cd0..ec9f986ded7e 100644
--- a/arch/arm/boot/dts/allwinner/sun8i-h3-nanopi-neo-air.dts
+++ b/arch/arm/boot/dts/allwinner/sun8i-h3-nanopi-neo-air.dts
@@ -76,6 +76,8 @@ led-1 {
 	wifi_pwrseq: pwrseq {
 		compatible = "mmc-pwrseq-simple";
 		reset-gpios = <&r_pio 0 7 GPIO_ACTIVE_LOW>; /* PL7 */
+		clocks = <&rtc CLK_OSC32K_FANOUT>;
+		clock-names = "ext_clock";
 	};
 };
 

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261203-arm-dts-nanopi-neo-air-wifi-lpo-db864b0c0720

Best regards,
-- 

Abel


