Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85AEF606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:10:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=150idztE;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OaJSifUf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GsxJObRI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=skhwC36CJQ4KiTG7XBbnHwijNPHeKsXIOGd4HZ8G4As=; b=150idztE85a3UjRV3ZniquwTp5
	toQQaKRfE/bt9LT1xYrgFMnM73L22AWLloCD7vwhNZfMtLq8nFvWtq7trf6JiJG8Z6h8mXMP6SjMM
	qTxb8pjyJDcewUxgvREMuzU+Ju2e5w1GB5qlk7W517eMV2gn31CuG6zGyv+NGEWD6g++9/ioe3FW0
	Q6EMKOlVfGt20ha1bULaHfw5GwJ43JDXH8MHcdyoorVDXzXg93LOHH0WcbRHMPQRgMf4oc5ASFfJj
	GKHjzQKpfzuV9pKxC8QBUoQ4/uIMNvKuL0m+xaFstW+vhsFlqAPTxu/1S+hEmqSn2SeJYwkufWjEV
	1nGuxTHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbc2a-0000000EgpC-0XsX;
	Thu, 10 Dec 2026 11:10:24 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbc2X-0000000EgoO-2yY7
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 11:10:23 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7J00q3177822
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 11:10:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=skhwC36CJQ4KiTG7XBbnHw
	ijNPHeKsXIOGd4HZ8G4As=; b=OaJSifUfeSky+Qz9bvJKJWp+jFLGm2QkDbz9WO
	oEFxd7kASO8lQzeMFFw1dBPBsyz5Az3ViP5AH4ZubxZ2kgobcLkkNOQPM6mU3O1v
	o4hEKg96jZyjq+S4iV6VWYbcRpmCUXnj276bvoOnV3LTrcWP1QKorNyKi8PjXNeM
	2R7deGe4P8ujVI9GezniEMWzdF83awbROErgqfA/PVvGWrTo/VINaEirLLKquUos
	lcDVcjeEVkCYiaq89yrbdgYEA1qNc7nGAioQADscynM1YNCQ4XvuRwFQo897J93I
	Xwz0DVXNWRiCYMtgFXsWgCQUl5rM5AZ1x+yS3Jc+uffZEklQ==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8gu6u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 11:10:21 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9a103a1c95eso57541241.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 03:10:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796901020; x=1797505820; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=skhwC36CJQ4KiTG7XBbnHwijNPHeKsXIOGd4HZ8G4As=;
        b=GsxJObRIiVNyULlIyb+sUtijjeBfXTd9SJo4XBONWEvEbaDVWDXlmkm94cx2yp9zAZ
         cPtxG5vJ5qXCqXx6JlxbC5omilcFTbF8fLbBApsDDOlzQzsCFp3JhPdB3zizo/fn0xVm
         uMMdJ2q9W+a9f6OD0A4CH2tUGqMA6S2eEzchPRvEjlSEXP/gW3CYyLEt/U27YF4EL3Mb
         soq4kyOzH3zgt5ix7BAKTtjaJFih0fZLDy05ZEfLP4SDnFglWC0NB5xqAjKg1/GlN7Ox
         2/Tut9LH7tZJGmtRKpivufyuzEfmNyL/f453X78JrMSuRbHpxd1Ufs6Ivsk8SlqLzeOb
         3NQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901020; x=1797505820;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=skhwC36CJQ4KiTG7XBbnHwijNPHeKsXIOGd4HZ8G4As=;
        b=Ac5Ax4kD3fcuLHOAXwyhGTcHXa1TzsMlS38ojRN/BKgvQRu3BxbyNYKMvUuLHWE8Hn
         KT7zoq/0D0U1diHhteZq9a2Ch8muShrdNgwOuUAlNjElzDLP0OR2TJflLaJpG5mcQiHz
         356nbNq73YIDTF8WOnS2QTV4Aus6kTELHG0IpurEWKkmBkpuYn6cZJDPT6XBghex6PK7
         OGEhVfaiEIjI50GS5X7x20iatOHasIITnOrORA4KmfmCoTk0RqrDI0A44rgOErYZJ6G/
         EL1jfT6vwgDj2LOzm3uqkygG51B0SGiInhm37R6hsV7UFYTLP0gw5iZ+GuBtTcz8iQQH
         UTsA==
X-Forwarded-Encrypted: i=1; AL+hErEjXTn7OneJr0kkVMzo7M3YFr9Yd9VoWyX/d5F8Vt2Okb4o0KkpvZ+07qe74nkFweKqW3+PEY6Ine6Txku8kV91@lists.infradead.org
X-Gm-Message-State: AB4q+uGMSeRwZZDhLydaEVQx9AD/Jxe+CdrJ0CG0JqeNCxxRcEEFwHO0
	8UlKw0qHh57B9YiooMuglMHd9aT3Q1WwFbrVVwi+JYrvKWdLLh3ZrDIfVO/z4o0l8lxXbbFM6JE
	8e7+LgcavpVyo6vT+6H9OoxgHIraga9X2dqtp7gGE4b6xnaYQMYqw8Uow/5RVePf15o+SBSPO2l
	A7yg==
X-Gm-Gg: AZFdTZdeH8n2AZctWF/hPS6SgmcuXzvCO8pwNqX0+qtWTKYeb7wIHFRaqomRbLkgu13
	hpoW/Xc4q518iivDpLm7cTjnWs8AElED7DbF9h+mREiTxxdfZqcGH71yHceSk24pb5V+/ehziS1
	RTY4AsuFzOmijIR4M6oUlNRXEjPw6AXXEq1HvMYeE7HwdYvVyPCS1XmhKiZvY+HLSQBdtAYr5Tr
	LxZf7jPDD9U5PGMpcQkKZN0bCwWU1I+NDyfkCdJOa2ZxQm37pZXm/2SJYfooaemu3J31im7g7in
	36ekdQJl64AAJqoO+l1RTBrGunlxgJKL0uRbT6e6PxpwTirLOIZxD+MVpgxqhBhdTADfYotmiZq
	wtc6vPvPVdZ6QD2AALDoRgrdWzNnViGeRLcz5cztUi7MPdEgjycmusaWc+fqMY1Q=
X-Received: by 2002:a05:6102:688c:b0:7db:1501:fac3 with SMTP id ada2fe7eead31-7db48f21fcbmr2563002137.27.1796901020024;
        Thu, 10 Dec 2026 03:10:20 -0800 (PST)
X-Received: by 2002:a05:6102:688c:b0:7db:1501:fac3 with SMTP id ada2fe7eead31-7db48f21fcbmr2562970137.27.1796901019488;
        Thu, 10 Dec 2026 03:10:19 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e028671715sm11397219f8f.27.2026.12.10.03.10.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:10:18 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Subject: [PATCH net-next v2 0/2] net: stmmac: preliminary RXC gating fixes
Date: Thu, 10 Dec 2026 12:10:01 +0100
Message-Id: <20261210-stmmac-rxc-clock-fix-p0-v2-0-eded2a70d723@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/4XNQQ6DIBBA0auQWTsGqaJ11Xs0LnCKlVTAAjU0x
 rs38QJd/+T9HaIORkfo2Q5BbyYa76BnomBAs3JPjeYBPQPBhawEbzEmaxVhyIS0eHrhZDKuHGm
 SDfHxIttOQsFgDXoy+ZTv4HRCp3OCoWAwm5h8+J7LrTr7X32rkONV6aauu6at+HjzMZbvj1rIW
 1uStzAcx/EDs8aws88AAAA=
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
        Jacob Keller <jacob.e.keller@intel.com>,
        Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
        Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-sunxi@lists.linux.dev,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1a889d cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=GSZ_aaFr9CW_KNNNJI0A:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-GUID: 2M5tjNljLkf7KgtjH6Gi0su46Z9da_Q0
X-Proofpoint-ORIG-GUID: 2M5tjNljLkf7KgtjH6Gi0su46Z9da_Q0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfX5zKTm5GuIkjQ
 TbwKrGkgerPk4ERU2kAKcxqpl08r8vKjmTT7DdcwdStxBtMyzbTA6FMAAkyLH4fq+zTFWCRdp53
 IYB6vwfOoknfydcW5p7IzFrErvvy/nIYgq2OkucsQ6hmkNAf0B2EE65CN2VV7WTQvosYEwgsvEn
 BsHQjeb6VceUoriLsv17ztGayqAlTYtthfnNU1VZcDCUVUWt8ZlXPJL/CeJkuzhJchGw2/ecgLm
 Dt7AEQbY5TRco97BRmab7JxbCZFvh5QxIH/PjOy/cxnL6yKvWgsTg5VvR8hmaDqjg4NqVuVrEXP
 vVMgYVclWOmz18v8l6ELbU1o045ZgHggxQUfawlid4DkBh7eqMgZug9GUKZwFY5PNOc9BmbqV8A
 QfBpUdUUZvnlsNAvYW6h4g3zKOQ4Os0Fxu5GJgdG4/4+0pviNWvWallIJYMEqNzFjlm/78PGFk/
 5h8MOReJeVVJrVa5bzw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfX0+dscOloUNe2
 oYpA3KLUqa3WLGr755A+s/vnAQgG80bLDpBflMoD85c1s/aoZbb1J/+PNiAwejVaQa6I8n23V3v
 5FusAuDippvSPUAGe0vd9K/Xr/iQztc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100044
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_031021_754540_0389C904 
X-CRM114-Status: GOOD (  14.01  )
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
while RXC clock is gated. Please note EST and PTP configurations
are not fixed yet.

---
Changes in v2:
- Fix rx filter selftests, including syncing rx_mode after the
  promiscuity change in the flow control test
- Drop Fixes tags: net-next preparatory work, not intended for stable
- Link to v1: https://lore.kernel.org/r/20261207-stmmac-rxc-clock-fix-p0-v1-0-9ae54485710b@oss.qualcomm.com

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
 .../net/ethernet/stmicro/stmmac/stmmac_selftests.c | 11 +++
 include/linux/netdevice.h                          |  1 +
 net/core/dev.h                                     |  1 -
 net/core/dev_addr_lists.c                          |  1 +
 11 files changed, 98 insertions(+), 70 deletions(-)
---
base-commit: 74dc3c3189899f71375c338de32aa49bcdafb264
change-id: 20261207-stmmac-rxc-clock-fix-p0-cf65c0b36786

Best regards,
-- 
Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>


