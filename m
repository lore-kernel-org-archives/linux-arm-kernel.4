Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39C3D606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 10:02:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LiIXqKrh;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NYQWHW6U;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CEGTj/s1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=YXgJGLV/tq7pFcPwLO+zXkZwWXmmbVtvZ2wmIxSYRnA=; b=LiIXqKrh9ulVY7nHx5EnEdfPsO
	FbS/4gnM1QZQ3G2Ma2PryR3pJCcdO4/wL1pDX2wKQz1oUMFHIlEzkE9FhHy7z3VeNp4+9kqCsq2+U
	7RFGkmUMBrst1Cfg8XNfkoxJivc2S0Xnhx823JqijE98dq3WYyx7MffKbahptZyHihwMNuL09pISQ
	g7bq61ccx/w2Kr1wnz+TfR2022rD4Pio/Po8fme7UtkEbJrPPznL2hxHpma3YlAdIS7BIvi23Q40N
	///ebyKjPFpQ6+3LScVqIiOzUaZ1MYLlEWYMFpIJnEcvuVtzpQkr3VpkUqQFyWjWjjXVV2VIoD5d1
	VplIVDCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVY0-00000005BK1-0gOv;
	Mon, 07 Dec 2026 10:02:16 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVXx-00000005BJJ-1wXN
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 10:02:14 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jw3F1900750
	for <linux-arm-kernel@lists.infradead.org>; Mon, 7 Dec 2026 10:02:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=YXgJGLV/tq7pFcPwLO+zXk
	ZwWXmmbVtvZ2wmIxSYRnA=; b=NYQWHW6UZhFXU2gFTbCEzxAXaZyhumqlei6h+U
	YkJ6GFZGHRu9x91zPJ3WSOiS20ribF77XI2RoxwAV1KfBceF4d5kHd0vXb9i5wNo
	hOLnLwfZhUskUAzTgjSowQm2hgrjkUvtsii5snogp7zqFHnxa6+O5CcwbENiHLyV
	va9ufcsfNrx1bWezG1l9WzwNySEeL0psGiGiV8UCXKe1VinNcKbFKCs/x8XCcw+8
	jbRM9axVs6eFifAZCLHvNFu2kD0LdFM29dDaZvhKlfnqZMd+YZWYtDzlxrY3AV7A
	BMzlR24lJT+XlUjqR3ErX0ndNDZl/BEDyZdWZDLKkHZK0Fbg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0s61q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 10:02:12 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f5844cb60so561141085a.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 02:02:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796637732; x=1797242532; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YXgJGLV/tq7pFcPwLO+zXkZwWXmmbVtvZ2wmIxSYRnA=;
        b=CEGTj/s1LpWVRIwVGDhGDbZqvVc7crrKpaUwkMMTTP7LUlEqwKQTEXnlpc1vy5xAeN
         +la+5uVfQ6aMIdjOamnyBFyTonKAofpwqExLCocCZOulQpG4pJWNmgbUKJ6iKHddL94J
         tUxq0cNCykhIuT1/s1Y89ZzXDLPH2I3/Di2v+IZIrTmeFTe+7if+bhvNJA8p0nr1keGE
         ba5mybJuiMRrvY7TBcUih4LTF9GKs43mafwxYKy2ywbAmNRCeiJyYwUDlslkgJXUbR/X
         GweuB+o29hKZCozCRgy7XejcFS+yEZbt+zey5qIq3ldfDU7fSNvYTc87AxyGcD/vjvHm
         CfPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796637732; x=1797242532;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YXgJGLV/tq7pFcPwLO+zXkZwWXmmbVtvZ2wmIxSYRnA=;
        b=Z/7m9DJtYsOsCZQYP0GNn8cnmOiofHupOoFOaY3cyg1P2fhuvRh4+Ri54q1YFwmPDq
         TiehxpMOc3uMQaQrXf6T9GolOzueJR1e1YFBalSsd0t3nIafGVoBimMup97psyfGGL3M
         vpAa3w0DM+h+qcqq0vt5x3CbgE6f1jL9Fw1VGmZpilyEeCaRHSgs/gMja0aTjJQg/WKc
         2ar0uacaEdzycSz1IYPM/B80O3ufRLejoJ1c+uuuwwBx9z1zUFstyORuZPwOy3ExuJUZ
         dJ6/c7mSlIZAHfXah/NqHh9cSl1vRloWWyZVpiz2Hb91aqpZHpsoW502im4sW01hu+rA
         gKAA==
X-Forwarded-Encrypted: i=1; AL+hErGRK0kYW4mTNfG0cTBrVlGI2Sfa7cAH4ujDeoxZfvsE/qsntHX0t2wNjJtZcsjKxH/ixckiMAGjfXCgLmOcTUKi@lists.infradead.org
X-Gm-Message-State: APuU4Z90i2/hG3V4dNBCNZbYVKQa3u28/e1Mw+E2/D4g3BaxYb+g/wTk
	qN5j/Yb+ZKrIF1hKvtklneK9eiJnTCNRm4BCq6kWAsIEarkKqLTejWytWSM3LLgXPEFq/JH0ew0
	QH99FwnuBSp5I1kVNljNhlGO6w1OYd3FX3HTW8hSPQUmfKlcnYGiaMrHbuuQezKDibROiKjLxDx
	OLsQ==
X-Gm-Gg: AZFdTZdUDFuYqdXLCquPs1r6ENRUXt8SDDq/B8Fbp7SbZI5PTmTFiSVFGaq1Pdv9jYt
	7yTe1K7iYLKUJhUaoBZ44xZGFyuhH71PtNVd2k/uD6cK809yM1qBgZBXr4Xd+OP0YxB6Sp8nHi2
	h9GD1+XnOv6qXtHQhC3CO7XKYiICFSVoCrdt6kVEYGTeqAuwE3xGWe5wgZ13GVFHRdI/vguWUJT
	Pc2YgOLtTQ9zO9dUgsWg91OwEqM5sXqRVipmCker7N2VJhOHAx1ENIGe/NeGTjmtFcQlrlVmukJ
	ThvFq49mlISc4K4BLdL3HA+fCd23DsRBOIn8Kq4otDaCEoYAYqIzZfmaWT4PTWaxIrEFt/xskoe
	l8y7jx9GZBcmUqRGtKYysxYuuDRqzyQMdzNDp2rtB/r8ozCcmweE7nox4q8W89eo=
X-Received: by 2002:a05:620a:6c11:b0:93e:c12d:4ecc with SMTP id af79cd13be357-94a72383bd3mr1868561185a.44.1796637731797;
        Mon, 07 Dec 2026 02:02:11 -0800 (PST)
X-Received: by 2002:a05:620a:6c11:b0:93e:c12d:4ecc with SMTP id af79cd13be357-94a72383bd3mr1868558385a.44.1796637731306;
        Mon, 07 Dec 2026 02:02:11 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a30absm375480095e9.10.2026.12.07.02.02.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:02:10 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Subject: [PATCH net-next 0/2] net: stmmac: preliminary RXC gating fixes
Date: Mon, 07 Dec 2026 11:01:54 +0100
Message-Id: <20261207-stmmac-rxc-clock-fix-p0-v1-0-9ae54485710b@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQrCMBAF0KsMf92BNGIquYq4qONEB21akiCB0
 rsLvgO8HVWLaUWkHUW/Vm3NiDQOBHnN+alsD0SCdz6M3k1c27LMwqULy2eVNyfrvDmWFM7i7qc
 wXQIGwlY0Wf/PV2RtnLU33I7jB/2HKXJzAAAA
X-Change-ID: 20261207-stmmac-rxc-clock-fix-p0-cf65c0b36786
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Chen-Yu Tsai <wens@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland <samuel@sholland.org>,
        "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
        Jacob Keller <jacob.e.keller@intel.com>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-sunxi@lists.linux.dev,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfX3VHUQRMNjesT
 qeZdcLoVirg+zUg2z/IcWuT5UmeeeOJfVWr8P2OCaantzBokznZPXic3XCiKJzJYnZ035mZlvwY
 UFxofCSUV/xWR4iHkWSpA+/9f+7nwHUrLCdYjkeoXIkNSEXndQvHxYTgSg+pqumBols2EG1eLZW
 peC6JOVsc0DKond0SEvOnswr9MryAC/1/o+X3WiN+pH6j11BLRZ8GbJtpd/2NLJWG5QWm4jYx2F
 UJZt39DmJ77sqTHapjwPPoN7ytUGB3H/7G9G0J23815bgOpduU84HuCvShFGWLd4e/hwc9LOmLr
 MsyC5WQER3y4HzORtw54n3H9ib1wnHufbYnK0QtG8szf+qPvy3OCRc1OWeKMw1epnnLwX8OOyQc
 CfYWsEoorP9Ij19S2exByMsaohxZsnUT+VfJXfke1dRbfqpzfQ42PMBFoNdJYI6RGRUw+l8B0dd
 4Ek7FEiOgZ0zkzxeCxQ==
X-Proofpoint-ORIG-GUID: Zhe-mzn7ndpNwM9GnAJDIhO2UArXP3R5
X-Proofpoint-GUID: Zhe-mzn7ndpNwM9GnAJDIhO2UArXP3R5
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b168424 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=ieApJITQIGwm7QG_ewMA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfXw4HjfP2/h2M7
 H2fVB37LstWJbYn/XvXfaWOCGmUmjbgKjErEoGezWgtmNR+AW6AiJIaIywlBgJNTikd+JNfaJI3
 G3J06qXUuEQuQqKXomvZ+5C9R38gezA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070029
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_020213_562592_7AD7C57F 
X-CRM114-Status: GOOD (  11.80  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a preliminary series to fix MAC/DMA registers configuration
while is RXC clock is gated. Please note EST and PTP configurations
are not fixed yet.

---
Lorenzo Bianconi (2):
      net: stmmac: implement ndo_set_rx_mode_async callback
      net: stmmac: keep RXC running while accessing VLAN registers

 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c  | 15 ++--
 .../net/ethernet/stmicro/stmmac/dwmac1000_core.c   | 16 +++--
 .../net/ethernet/stmicro/stmmac/dwmac100_core.c    | 10 +--
 drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c  | 15 ++--
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 15 ++--
 drivers/net/ethernet/stmicro/stmmac/hwif.h         |  4 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 79 +++++++++++-----------
 7 files changed, 85 insertions(+), 69 deletions(-)
---
base-commit: a16891a6c2f7d76bc491eacfe35e9e6408d7e4b5
change-id: 20261207-stmmac-rxc-clock-fix-p0-cf65c0b36786

Best regards,
-- 
Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>


