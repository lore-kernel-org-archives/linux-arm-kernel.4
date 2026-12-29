Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78CFB606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 11:21:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=apbs1kRp;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jqbryHbq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VTyP/bSJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1/Wmp5QpXKRyLYKMWzmZ8uyDLYWnEPWpcFCNzN0b/S0=; b=apbs1kRpDMy3Lh
	LDZvGh7s1WojwrD5kexHCOdeTRVnrpLlTjHL56BIAmHmqDFM9xk6uu2j8Pur+3hv6k97bSJpCT5D7
	GRYUuqL3guz7w3kc7cgheCVqEDqozBNf4GTTUAFcVYFklRTuIOICD6uieDHkKhsP7s+q7pty4zIOL
	vOhK35QBaejrixR9uZ1+lz5nt+BF70e+ZM/Qxv3r0croKAAyAOmeGk7Wm06NMEDjXO3KifMCDQC/E
	YH6tlBr3fPfvMxVguf8uvJ0WQaOP8xWKRS10H4uInGOO7edb+8G4OymRLdejXKlDRRbr7MQpESyzn
	UZTDUIOYF8NDcbY+BTew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVGm-00000003pTv-1aFX;
	Tue, 29 Dec 2026 11:21:32 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVGg-00000003pS4-3AkV
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 11:21:28 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT7kUZl2522939
	for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 11:21:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1/Wmp5QpXKRyLYKMWzmZ8uyDLYWnEPWpcFCNzN0b/S0=; b=jqbryHbqXylRo/KO
	WCMYCDgQxF8txzQ6wVBlY+8p+saFsm+yiAdPyCczcGxi86mnwh9YCrG1Ec0MTIfe
	w1nKg9Z7gA4fB37U/fSWEVeyXA2RcMNznQN49kqMPO+XrZpDhR77sVPuytp5D18X
	sOxuFqIe3VVL+O3MUYBiglg5bM84z9SxIms+IOEcjgVvRHkpWHcbiOdQRqQgCR+3
	Eru6odx0tD98s8WD0Euul4utJ5R+/06wZiDVPjN/AaxS6JuZySY4rZVEfcDj/wNS
	EsPHNhuN3UaeeRuOyN7vWMkdP5/OgDZnEMd1pZA+ruSvCGw88QNFswqEkd9q515h
	0Em3ww==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juphn3s2g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 11:21:25 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f716ab12f6so76485225ad.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 03:21:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798543285; x=1799148085; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1/Wmp5QpXKRyLYKMWzmZ8uyDLYWnEPWpcFCNzN0b/S0=;
        b=VTyP/bSJZg6ptC0bmB5joVU6aQZ+Stlv0hmusp3mKfFsVVThgNcgveSr2nCUX+EQv+
         KaFY+lJeaU0CuY4U3F4ZtQPkd+uJHtcQhtr5YryRojIELZrYU/fc39Uvv1UYlwWgn88i
         dvgohPSNYgOzljv5OmoPuroqOOPRAU4ylsvRLOURM9+c6jno0B/2G9OQWjIHuVvxxdsr
         sNVjieekfPyli8wU8nmstnhJ3tPnJUB0eaFIaMwbx5ToAbRygBzSZlkwdOcdm4roBkbj
         Ylm5RS2KyFc5kHFnH943qZIr5K3Cy1tzRkXWpR0HlOXiDiddbwHjqC2Vwh09yV1UWEqZ
         JSIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798543285; x=1799148085;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1/Wmp5QpXKRyLYKMWzmZ8uyDLYWnEPWpcFCNzN0b/S0=;
        b=FW5Ix1RMDlfE/Oh9KInQbuOvalblTpfP0daz3ZwZ/KTwI5uQW/HI08SLavDR8QDuPB
         1LQixNFfWgtJwey09GjoUYF5O6fF7FbLSGTRo44Bfm//Z8RwPjQRY0w6A6rRyp3N1gAY
         QZ46TuqkVk9AHXHTAGqC4kJazQgjzNJ+7DSDPgti2KJDikCmgd8Bly/qkjcwPC7p1bC0
         dPLQBXUlN/o3VBW1YQf4zgidAI2rP80VaadFQ4M+Rx8SAQcM+K8g61BXi/CB8GMLmpfb
         wU5pUIT+XlO8GjJtNRLER3UUQEwjcGxZK3/j6k+5SdHIfROV/WMc3mftcIJCSA9x2sxn
         CIuA==
X-Forwarded-Encrypted: i=1; AL+hErHI3mEFZfxTkd3DHMHUZ9Ij14vRAgtnG+WyQrS6aRQssuGby/d9R3HgxcDqyaNlPGDz8uelxJ2LYuJuZWaWgXuJ@lists.infradead.org
X-Gm-Message-State: AB4q+uGdo6xo0SCVAKM5+s49dKWK0o7dAR5itzsr258hbwmuhsKxHN3A
	K/LqZUqylox/HKMz/BtqlkxnBuBKNLg3iLr2vKNjlxx6fn0Ggvu+5xAB6OUQlEj6mE33hMCvPog
	WY/e/gBeCaR2b5UQN0weU1QkgA0hSupu/+InNje8IYyD6Zx83LLk+ravtpDaBKCM70W6aYld7/i
	r19Q==
X-Gm-Gg: AZFdTZccR+5x0aahHzR95GpXUrrspSkl7YA6h8BMxVAwWX0J6YaFeZtFxxC5dXYeg9s
	6ONt7Idzvfi18MGAOAhnO16zpybNcabFQjYpZdPeggR/PKX8hGJbl61egKpVN1ZSzVkgT91i8Aw
	oUQT5WXyl0Nhoc527MV9Va3YZP7VLisHJk8PIRO2Wr2HHxplOnw7ZgpoH4NgfFDu0SkUN4JToln
	vvVniXe3UUhUze4tNytw85SNg0HvJ3QnIRXO299R4eN4r/BbH95M4uj1Krge2ttbGIYas/jjHZA
	KE/FjSIVAZIK/Fx/mwr69BGrWxt2isptGpYf9CAE1+Rh7YO6hfy4nwkk1f6I6TPRDBBCHSV3Erw
	iNjaVX+b0MJBo1PmS87G4tzFy3HgaK6iHgkcEAXj4y5bwDb2x/eyOqyiVDT0iBTi5jC5QW5YcAe
	mk/YZHNn8nTTt73h/N
X-Received: by 2002:a17:903:181:b0:2ee:1fab:158f with SMTP id d9443c01a7336-2f772149c1emr190266305ad.43.1798543284764;
        Tue, 29 Dec 2026 03:21:24 -0800 (PST)
X-Received: by 2002:a17:903:181:b0:2ee:1fab:158f with SMTP id d9443c01a7336-2f772149c1emr190266085ad.43.1798543284257;
        Tue, 29 Dec 2026 03:21:24 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7a4f45381sm113590845ad.14.2026.12.29.03.21.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:21:23 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 19:21:11 +0800
Subject: [PATCH net 1/2] net: stmmac: re-enable DMA IRQs after tc block
 setup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-stmmac_tc_fixup-v1-1-d3f8e69453ed@oss.qualcomm.com>
References: <20261229-stmmac_tc_fixup-v1-0-d3f8e69453ed@oss.qualcomm.com>
In-Reply-To: <20261229-stmmac_tc_fixup-v1-0-d3f8e69453ed@oss.qualcomm.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Jose Abreu <Jose.Abreu@synopsys.com>,
        Richard Cochran <richardcochran@gmail.com>
Cc: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>, netdev@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798543275; l=1606;
 i=hongmei.xu@oss.qualcomm.com; s=20261217; h=from:subject:message-id;
 bh=91MBvFvvHpYo9etZHoYC/0YhL48QBB1Gq9FTlfdTf1c=;
 b=CVyMQEsbmgrnbtjDDVSUau39kShopl1u4eMGp9GUJfPuIfR4NWmIEtizrYFTvl/tCtiBHz4uJ
 10QfFP0rOZsAq/DfaYP6rVrjPvv8EaF06k4mp378BbepB4gGDYznSnQ
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=rqnNBxkrL56yI2aoxg/FO85i7+bfMvJ7L9H6/wWidic=
X-Proofpoint-GUID: bNyk8nPXO4nOal_26kPB66WjpMkibd3U
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0NSBTYWx0ZWRfX4eZI6o9PRhX7
 cadQsDuFoYivzHUDC+0g/JjVKOmGT5/sX0EWFBFfJLlcBqu/T5Uos4xRRa/tH+cE+5NJZNgk4Hh
 bq2X4R99ZFyi1d09K9JPNU+Ij+gcnio=
X-Authority-Analysis: v=2.4 cv=OYMNnRTY c=1 sm=1 tr=0 ts=6b3397b5 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=a_kFHQQ-FGFnWVu_IfQA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: bNyk8nPXO4nOal_26kPB66WjpMkibd3U
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0NSBTYWx0ZWRfX+Xlqx373eSpD
 MoQjefFgwwR/FLiR9RdYQffE7waTutYkIrrSsH1FzMwrDxEigF6asj4jkmLg1JOKSUJMT/921GR
 qSbukHiC+8Iq5zUew9cEO5nQMNKzabnzSoyXmxN002SK0ZQrJBnZ7VjBN+kcgOrGy1ImwRWQs2d
 0+/dK1t12Ti2wM0YBQy6YjtR9tIchd3WooOh/fEoX+ZTEWmPhPVcZaIEPIxStpLsIT1NmgcTAbz
 xXQfrKGNaYqW/FpyON9RPJ1xMGziLKKnlRYExXFjnDx9KWq0RZigM4QWvCdAdq96nJ5DTlJh6ta
 +nUFl6U45M29cyiA0ijysrNzp3LECX2W7URI6pczgxf6NcOfSzk4T/xiNMOXbvG5J+lSC2ssk7L
 mhclKSKuyXsbdbkwWiSCkwNDPckc3zRba9PWR3KB/Ny3exn+vw7RkN0OBv8G3riGfWDicCHVDs+
 WZp2JyEZJUMdmtr8SjQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290045
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_032126_922814_9A301944 
X-CRM114-Status: GOOD (  14.63  )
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

stmmac_setup_tc_block_cb() disables and re-enables all NAPI contexts
around tc offload programming. If an RX poll consumes its full budget
while napi_disable() is pending, __napi_poll() completes it via
napi_complete() and the driver never re-enables the DMA RX IRQ. After
napi_enable() nothing reschedules the poll, the RX ring fills and the
MAC FIFO overflows, leaving RX dead until the interface is reset.

This is easily triggered on a Qualcomm SA8797 SoC by adding/deleting a
tc flower filter in a loop while line-rate UDP traffic is received:
the RX channel is left with RIE/RBUE masked in DMA_CH_INT_EN, the ring
exhausted and mmc_rx_fifo_overflow incrementing on every incoming frame.

Re-enable all DMA channel interrupts after re-enabling the NAPI contexts
so any channel left masked by an interrupted poll gets its RX/TX IRQs
unmasked again.

Fixes: 4dbbe8dde848 ("net: stmmac: Add support for U32 TC filter using Flexible RX Parser")
Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 725479c0fdc6..afa5b9e0a495 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -6639,6 +6639,7 @@ static int stmmac_setup_tc_block_cb(enum tc_setup_type type, void *type_data,
 	}
 
 	stmmac_enable_all_queues(priv);
+	stmmac_enable_all_dma_irq(priv);
 	return ret;
 }
 

-- 
2.34.1


