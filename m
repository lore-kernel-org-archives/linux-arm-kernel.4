Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4681606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 07:49:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f3mUlddj;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OhIlsVzI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j3wFhC3v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lAf997VfxpA1mn/RTGmhoKSY5gwnaTCk9+IKps2k0vs=; b=f3mUlddj0KDqDc
	ol79UzA798/tXQ+zfrkUzXag22U/dWMCgnog63E9+FiWRxWxMGz0zAq8iZv+riwEJbMktyz0X+VGY
	K/PgucWQnKStaGd4mFRUUWNiH279M5lpfcLirZ6lO0wDsKfU4k6wTHksubCif98/ZHx0VI/FMwoqO
	0SPXejWq6sRIOJKCBBDOygt3V5m0xShbY2vAbZvrCz3IknpbE/f2fFgXkXzNgLFjIKmV0UMAbsJuZ
	tc0SxFjV8aV02rx//wLW/62pwvFdQO1lFhoV8ZuqkktrUrtyJCOcLGP+1TbSzP4FkuQAN4vm2C71p
	tOIaQsU0ImaAnydFdRxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfY9J-00000007NlN-38ko;
	Mon, 21 Dec 2026 07:49:37 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfY9E-00000007Nk5-2syj
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 07:49:33 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL6fbuj2634403
	for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 07:49:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lAf997VfxpA1mn/RTGmhoKSY5gwnaTCk9+IKps2k0vs=; b=OhIlsVzI7B7dp3Df
	IKptUO83yWlGxhoqZaOJkDBnCQYwN5z7qfDkU+ilgO2jTf/K6i8C+tQ6+sCWdCnf
	inFXFQQdTYB/8mENoFYbY4Jwuua1FFxIN2SCEk+ucibnWOOzSVdOPpRLJYD8OZ9v
	qvhnBBA8cog9+28erh55BhJ/fZyG6QqSJ+uNOpOg1ZkiqGmZm+En4qzxeHYvLzYL
	N3/MMrkPxndmuTiCcAiwJlZcy1SbQgpwdsCFkir2TmxXUc/YQORFKPs7800u1wZD
	auWzJHn8qvT76SdOpFZcBKMxo4xNK2Di/IlBEQWsFsyiu3Kfa6kSkQLLolsRtpfy
	aVjWXA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2qr7j9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 07:49:31 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b574438300so5478800a91.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 23:49:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797839370; x=1798444170; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lAf997VfxpA1mn/RTGmhoKSY5gwnaTCk9+IKps2k0vs=;
        b=j3wFhC3vgbE/brFL0OZYnZUZ91GG+5+UMg1MM7PV0EXP1xd9xtrSJCDosvdwFlaRMt
         IPtMwEyLfdrfMUB2qowaWgJWR8xRBeU70Rfz9/UzdUw1EoPtOGyQzod22wTV8H20NmyU
         5mDjxwuQvpHEgHYLoVMMfl3ZfsX9SlYZVa/aoEOqY8NjGsVZPaA4bLCy1VQbg18PMk7U
         /wTxO0WLUKwylBCOXTIEL5yHrycvPKGZctWj/zTGaFuTl2KER87/A0R2UjHhSV56DOnx
         kDWf8JWjOuw4AD1ViNHGJcBG/wFAwGrddkQxfdrEtGxdNF0qAgVngb5NaNU/aUMYzQ9h
         uTqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839371; x=1798444171;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lAf997VfxpA1mn/RTGmhoKSY5gwnaTCk9+IKps2k0vs=;
        b=M9y2XUoKuyzVItZaGNefG/RMRvPhoYQmU+h6nZRuvfLVV9uIg/oEOczUfnl32PmcxY
         k1+rIkmgsNtMPl4UU8+IOyAmojbBQxbLyT7/OKl1XzoueNbr9BIWHtMtfwdmRiXrR8uJ
         vy55NEtFtkcmkLfINUhIkyTq2Tvj6GyBfquDp9BETphCtFYSnBJLTzp8JI22jUJOyVnV
         60kqMPv0y8+nibAkBfJ5virnIXtd0lP5rXezpoHDLXNjbBVt1EEC3N+uJfCVgKSWjRDP
         aaqRE4799qGxuL8VaSt97zYIoAbFIVllUCr6EGIokVj4SxABY3aNAgJUEimaAud+KZ3h
         3bfw==
X-Forwarded-Encrypted: i=1; AL+hErF1IxZ/mzOKOyA7I6LD3w5cTCR22OguYjUI9sapaUO+rW6qggdzYcp7uOjXHbi6oFrgMuOwS1tdfdxiKQMFHpxP@lists.infradead.org
X-Gm-Message-State: AB4q+uH9rHprKooaCXHnei3HFW3IpgmL0AA8g8b8ZreJsih7/5gZLNVh
	M8CZ3jo9gkUL2ZUbHbZcpdKcn1wze79J5QB18Buwb6UaeXB93uiXYQgXoWzBIjEY/N9EcnuWWTw
	YsHbiowM0ZMiop8gclZCX3KLLdwqbhdswKETS7vZcPqCZvsNdXurr5LztoaJSQpWXop6qobaEZI
	SCZg==
X-Gm-Gg: AZFdTZfCbhzrhjZMxJZ49JmfDmOrRgZhoDmz9HbqvNbA5ZZpCplXNt6zL1NyLIXWFgz
	cN2J2GLNJ0IkoL9ZpSsPmlqgsHOSEO5ZoODE/daaG4BnJbuPQpksjFfrer+sVNIhPC7eSJlP5N+
	fgWDaQt8cNry3YQEdnN8IRXLzgDUKsWbmRwYKlQFBlE0sVM0fiH+YSk45SxyuT7N5symKBA6O5K
	HvJPvsxY8hA0jFqcelrdTU/DBLuVFctNPCGY3uz6nINBQmqanlnwG26tjfeWtjSTirTo1yp0MV+
	XSz7O4sW6l/DKlN9Jhl5afO5gPtGas6xt7NQkdVgJZS6GUmfwrjCkeh+IGhruIvSyZp8mI7hQbo
	P2e634kbDtx8Xd2E55vizkCpQlgaMlN6lF8rst3xfB0bCTdZcQ1exIZWM72yqEMl3c7C0eBHKE4
	IjR9y9fsolng8Ekpto
X-Received: by 2002:a17:90b:1c03:b0:3b7:e592:9817 with SMTP id 98e67ed59e1d1-3b9b3afa156mr4626940a91.34.1797839370409;
        Sun, 20 Dec 2026 23:49:30 -0800 (PST)
X-Received: by 2002:a17:90b:1c03:b0:3b7:e592:9817 with SMTP id 98e67ed59e1d1-3b9b3afa156mr4626923a91.34.1797839369927;
        Sun, 20 Dec 2026 23:49:29 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f712e37061sm25892895ad.16.2026.12.20.23.49.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:49:29 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:49:08 +0800
Subject: [PATCH 2/2] net: stmmac: dwmac-qcom-ethqos: enable FuSa uevent
 reporting
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-stmmac_report_fusa_via_uevent_ethtool_reset-v1-2-bdf8ec3767a5@oss.qualcomm.com>
References: <20261221-stmmac_report_fusa_via_uevent_ethtool_reset-v1-0-bdf8ec3767a5@oss.qualcomm.com>
In-Reply-To: <20261221-stmmac_report_fusa_via_uevent_ethtool_reset-v1-0-bdf8ec3767a5@oss.qualcomm.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797839356; l=1138;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=cQyjDHnkZQOnSBQym0wf0go2P0+ZQCaT2RHh/bi3jdA=;
 b=LSS1D6iLQgQjNy5TaUffXaW0rJGCg1W6YVTQQvl+0YT3AATvUNhMaUUQQt5DT/wHGuUV6iu0P
 /Qw61O9pNvTDqS70DuoAUiLmA4VHY6+/a42XGJS1SBBojEYjQlUANyf
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-GUID: 37jkcHDY3akbcUnGWdzh3spOIlz2wOoI
X-Proofpoint-ORIG-GUID: 37jkcHDY3akbcUnGWdzh3spOIlz2wOoI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMSBTYWx0ZWRfXxOOQ1KPgvDDx
 CBIqGG8TR1G9TWPuFNNeF8Iw8CpNQJJeZY7hZLNdbV/LBMpE14vEWjTi+lLRXTJEdQ/rLLgm1sr
 dczVXFXaeMygqbrRMJ9iwR6Ab8DLmzo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMSBTYWx0ZWRfX7pvZhWMnjTo/
 7lNtAcvo2Rl9msQo7JtPmeDkb4wUCel24Xu7IGEW7g8Sj0hvN2ikGDpNj5pMHMFGmUjOa07I55V
 juqlXDTTov4/Ht7q1fj2c9y6gspEGEM/gZhcXRa3euR5PCJOCBm+X33USd3Tn1MUeFvhxSQ4/fh
 vtev8KoN8jQsD/uQ3Cu2sHhaVQhbByGkSH0bHvFyG7WDqOxcHPgXYWh5aXER4AnII8/JYqSq/Y8
 LQWj7hL9QBwZJ4TC6R+IwziNAS+DfVRXNBEULJuNupVzOMcV8GEcS4aEgzMQiVw6s7gS8Q7PzbQ
 4BgP1WtVVC/3kVEEuxmSHTpfuOSUmaTVksJKSm4286yseoaGZM/4pojJS6O5vouthd0BzHB7oIp
 bS7bY4JvULtj36rzIi+iAA/0nBwpQ05y+g/I8X+In9sdWb5SjT5qVpFrFMzqnf6MHgJklmX6Dy5
 2JmkeAOFJuVbd0ADYYA==
X-Authority-Analysis: v=2.4 cv=GqLXaU1C c=1 sm=1 tr=0 ts=6b28da0b cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=IeZn-EEC65Et7LrU5-sA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210021
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_234932_851968_D09D0CCD 
X-CRM114-Status: GOOD (  14.36  )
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

Set STMMAC_FLAG_HAS_ERROR_UEVENT in qcom_ethqos_probe() when a safety
IRQ is present, enabling the FuSa error detection and uevent reporting
infrastructure.

DMA-level and RX threshold uevent paths are not supported on
GMAC4-based platforms.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index d24509a4b4d7..061991e9cf73 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -951,6 +951,8 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 		plat_dat->serdes_powerup = qcom_ethqos_serdes_powerup;
 		plat_dat->serdes_powerdown  = qcom_ethqos_serdes_powerdown;
 	}
+	if (stmmac_res.sfty_irq > 0)
+		plat_dat->flags |= STMMAC_FLAG_HAS_ERROR_UEVENT;
 
 	/* Enable TSO on queue0 and enable TBS on rest of the queues */
 	for (i = 1; i < plat_dat->tx_queues_to_use; i++)

-- 
2.34.1


