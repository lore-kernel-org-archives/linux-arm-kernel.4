Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77DF8606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 11:00:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0PwbDaaw;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nzR3Toma;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IzypV1e+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=GtgtvDXjHa+3yBv9eGWp4j8hWZ72rOj3znKFfEND7bI=; b=0PwbDaawPwIw/x4qkRrcCgji2R
	MC5X1vsz2COhHBLt4R36AbO2wqScZMUKOG7OwZcdWAvAxSrWMmgq1ySlIjCSGeF0v9t2Ro/QLK4+r
	RBZt4Cmv6n3oO41wQF8y7aOm5oJoM/Ya3aq0aiE6asGhAOuz2lNh2kSL118ykHOQ64vnVr31z6qEb
	SGxaxl48tjJszRKN/01kA9P4n4xau35rt6p6ZAE8m8Im46DEV7yamPx62Ei+zYYXUsR4dZ8448GWJ
	1MEqjYXh8hl7eXPJl92MEYu9iGvv95L8Cr3txdjE32tpMC/+5yykzQKQDwmUF7PtkxqPE1KzlAaNv
	cfebpaqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgK4w-0000000D1ib-4Adm;
	Wed, 23 Dec 2026 11:00:19 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgK4u-0000000D1iF-2yYs
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 11:00:18 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pEEV2160392
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 11:00:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=GtgtvDXjHa+3yBv9eGWp4j
	8hWZ72rOj3znKFfEND7bI=; b=nzR3TomaCq8i9Sm1aUzeFmOswoAx7d14rfJEGc
	SIhN9FYrhCl/AiW2f/1d6Hvv6fCP9ktzoJNSOhcXee0y7+w7i/iZwP489fsYGCCa
	PdykYvmCBCbksEf0ckmKN7yDONW/8gg01adLYCU0frqKSVJd4yR7+dyo9k2+xMEt
	rBNhMxdv/tPTmgZNTdAy8Z45ipdTVwxoM7hpy/FQabyam7JVkmK2qKYigzQSQKuE
	4IGIvwq6OzPp6LUBm1v3kxtXatZXiwD5fLxBEeGxTRgAe7gxrJD/7vV4d5Fa8jIv
	ZgwgT3qz9m+QsBardjmiK6G9ZFStcVDd+cISgD0MfsACN1AQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9st8qvf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 11:00:15 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f71af31576so18575225ad.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 03:00:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798023614; x=1798628414; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GtgtvDXjHa+3yBv9eGWp4j8hWZ72rOj3znKFfEND7bI=;
        b=IzypV1e+DaoDUy/goJ9gVXVF9kKMC/SGPzW6VXCBT2UG0EA5VU8VwapzB10PjpKHq1
         MLT6eNz22mJxHUywEAq0MM5af0ie7ZAZEJQRQZTsUPcWpst8QKagrcUysiJ4MJbc8rSA
         vd+2ntx5SKhsnZu5n32h3CKB4b/ji7sUB2ULiHCJ3LQzANSmd/0u6XcrFaiff4Vgcv9y
         NSFFT0G5Ak2HgT9CwBxSW1su8b8kwMSfQJdKvDUpTZax7vHajJTTwtFtt7eRpdP60/kc
         W7sLTkbrGz43cufWbDGAdT7f7/hgLKQ8A1dYGawrwxa7V++4e43zPe4StRaeGgMhbhp3
         TV2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798023614; x=1798628414;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GtgtvDXjHa+3yBv9eGWp4j8hWZ72rOj3znKFfEND7bI=;
        b=viUjaestFe2H1oAA72MKe1TLTRrUIi0khtR2NKo405THTTj/ETJmd5jAhAXZLXagG4
         1LBGu6x5hSkeABc7bMMxOpoyLvwStHbQTpagNHaYev1//CMmjRhvvL5U2rx1+UY6EUPr
         a4WlOHH9MTat5XgRHonAgM8VV74S/mFXIpajIXEoQPzrc4qRHRGvogLjzDjrHawuUWJG
         5YCiNytLcsLv9eONrmQY9Kqsm78mEqiiTXH+ldV/3LNgzwC8swzl0uunXlkoqiYUtsQQ
         ed6lOOA3WvMiz5UUl3a0ZH6Nkm/GsyRXhbVNFAGfpIZqoTDBxCrFvt46TEOGu6k0Xxuh
         tV5A==
X-Forwarded-Encrypted: i=1; AL+hErGFSz+l3+PkmilSRzlI93aK4hBVDorl9GwTyJ2kD3TnifdRz8zzfkAaSt+uFH3rBivAUZt23MMlfDmPjdBQDaDs@lists.infradead.org
X-Gm-Message-State: AB4q+uHwVq6qDK2/fh5l5v580QmjxFO9noVdRcEd1MEc+qrwXQuolG23
	Akrw/qNhttpGMIWYr1McKxGQGdxVdOzJlXdaWAXKzkeQ9jebU+3Mmtut0eiNxO2JcNAf1AB4ogW
	UJ2PmK1gCK0WhpaxtEB9HUc/uy1D3aBanZIrUaqv/nxkMXkceXQe86+HwV6coS8AaZWZlI1dOM1
	+uig==
X-Gm-Gg: AZFdTZe1u5tyUd408PZL3tdjvhh4GHseZZLijHadmeaNKiforZn0rTVyGocx821gqwy
	4jJtBZ4QJTC1fIxDJhBQwVbyB2O2ErT5CmdU2RyH/E6ieo7TSC6VFPGmrrnlIkv79Hzh1qZ0nNy
	Hu1MlX7pwwRrD4YIkaazVvvTKvmJmzLYQYc2pRNRJrPwXZLAJK7Ag2R/hi55OocSBTi4ogVT138
	rG8QAW6qtmNn+3p7qCNJApIRCswx13ZIFwQQDDdE+Z9JGtBYpDJ8rAaHlhBF1+JEmkz5yybfQre
	uL2fHbxkeaXluW/1NqP8fVzqlHCAul5ebXeOXOLYg77MtL2pMnuc7VI3quRMngEKEwu8LTEixXl
	ReyjFiBCnRFVFFOaIYtcR4QE3R6HG+ggp6i8Dxa22DXnYpQLIALhNRodXq/oI6a8hMaayo7vRMs
	NzOs1JD3pLl5QIqF0=
X-Received: by 2002:a17:90b:39cc:b0:3bb:a373:d99f with SMTP id 98e67ed59e1d1-3bbbb225544mr4284253a91.11.1798023613385;
        Wed, 23 Dec 2026 03:00:13 -0800 (PST)
X-Received: by 2002:a17:90b:39cc:b0:3bb:a373:d99f with SMTP id 98e67ed59e1d1-3bbbb225544mr4284219a91.11.1798023612792;
        Wed, 23 Dec 2026 03:00:12 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm3296897a91.1.2026.12.23.03.00.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:00:12 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Subject: [PATCH v2 0/3] arm64: dts: qcom: Add IMX577 support for Monaco
 Arduino Monza
Date: Wed, 23 Dec 2026 16:30:02 +0530
Message-Id: <20261223-monza_sensor-v2-0-b1abc59269db@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIALKpK2sC/3WMQQrCMBBFr1JmbUonlLZx5T2kSBJTG7AZzWhQS
 +5u7N7Nh/fhvRXYRe8Y9tUK0SXPnkIBuavAzjpcnPDnwiAb2aHEQSwUPvrELjBF0SuFBlttet1
 BUW7RTf615Y5j4dnzg+J7qyf8vX9CCUUjjDS2HRRanOyBmOv7U18tLUtdBsac8xfXc7hurwAAA
 A==
X-Change-ID: 20261218-monza_sensor-7991b14ab7a6
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Sashiko <sashiko-bot@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798023605; l=1635;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=KgR5yK+QoyEgP3wJR7vMSkGDko7a5MInT1eASpi9+JI=;
 b=1oovBeTLALEtSYfGFRIWAKo4vMcZlviXLguIhFSmQlChruYFD4rm0ciIQTB00DhpgfUDZFNDT
 cBPTgr7yDMuDpxa92tzyi/s5D2EVxlIQATmofRxRRzaKgxxjR1gijZy
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfXxR/dFJ/N09d9
 P3xIi8CaDnhTzlljNXr7chwfa6W7vvLR9njL/+gS6aVULMDWTWEofsifmAR/jIgbqLPysIjl33e
 /l8jZZiY7QPGuy1d7YC1TvEDZU5Atl4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfXzjiVSK+0xFw3
 ovpAnITs9TZLyefaZs5y9YlbiQl4tGpYlTFm5OXxACgx7kcSg89Btz2VGBuK4IaebdGiLTmcsMa
 qBURoCWKjSavPbksYMbv4ePnTP5J1sWGMkxcsqaImfkOeNnel7SW6yCPbM/PxLJjF8QE9KrCpQV
 ngK0l+mGHlnp9nT0L9vrVcLp4dweAGgy5Bg9uz+Y0Q9vWASKVeJ2/iKWNn8uD2fxYjCBezYrd20
 Ijh+mXi3bSbDDCtsleEvN54Jn9C8ERyKIto3aBF6s3eIZMTB4j3XvYbbQlF11TaB7wsy5SSdRP1
 I0Ris02fnUW+O9Z8p17Beq4FDvX9gfNFZxn3Wd80IS2QqUKSscr/exsJVRwvtCImzTHFS5s2rJo
 Le6/SfwPK+B3BaODbX19jb/veaHurrGD66sHMtDNcnOJu4K/642Vk+jYxvBvQTU4xDh1fEH+e7F
 ekPYriHshZfMvGvo5hw==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2ba9bf cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=AIaEhjwAKverxwsRFK4A:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: KnnMAkBzV2JVvV714kldks_Pccc0fKyf
X-Proofpoint-GUID: KnnMAkBzV2JVvV714kldks_Pccc0fKyf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230041
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_030016_910533_F57CB9C2 
X-CRM114-Status: GOOD (  15.09  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Monaco Arduino Monza is based on the Qualcomm QCS8300 SoC and does not
include a camera sensor in its default configuration.

This series enables an optional IMX577 sensor via CSIPHY0 through a
device tree overlay. It also adds the board-level camera reset pinctrl
states for the three flat camera connectors.

The overlay was tested with an IMX577 module using libcamera:

  cam -c 1 --stream width=4056,height=3040,pixelformat=SRGGB10P --capture=30 --file

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
Changes in v2:
- Add a GPIO line-name fix patch for FLAT0_P17_GPIO; camera reset is wired
  to TLMM GPIO64, not GPIO65.
- Drop the unused qcom,sa8775p-camcc.h include from the IMX577 overlay.
- Add Reviewed-by tags from Konrad.
- Link to v1: https://lore.kernel.org/r/20261218-monza_sensor-v1-0-b2bc4891c1fc@oss.qualcomm.com

---
Nihal Kumar Gupta (3):
      arm64: dts: qcom: monaco-arduino-monza: Fix camera GPIO line name for Monza
      arm64: dts: qcom: monaco-arduino-monza: Add camera reset pinctrl
      arm64: dts: qcom: monaco-arduino-monza-camera-imx577: Add DT overlay

 arch/arm64/boot/dts/qcom/Makefile                  |  3 +
 .../qcom/monaco-arduino-monza-camera-imx577.dtso   | 71 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts  | 25 +++++++-
 arch/arm64/boot/dts/qcom/monaco.dtsi               |  2 +-
 4 files changed, 98 insertions(+), 3 deletions(-)
---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261218-monza_sensor-7991b14ab7a6

Best regards,
-- 
Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>


