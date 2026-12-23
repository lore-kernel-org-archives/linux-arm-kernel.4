Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FFAB606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 15:43:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TjVxlDGo;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lOryuQoV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f6b8dNFq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aMqQcTYBUWuVxtQpOAP6bd+Itex89DGAjafIZL5M4ys=; b=TjVxlDGoJmI380vTKB7TOhqctp
	RMClmZP6iPNanNt53/TSU41V2mAfJJjKuQ6S8ibwaVnNVvuzUUni87koDI3gCoPoYJ4arhjcuFipv
	V0G60z1ljYfvyMVrQleFEbA8HwyMQ0rfmI4UMyhAh0eBEyc584/IAqgYr9CGAxRblWFRqyZohw7dp
	sTNJBj8Z40/NXcDrwnfzzXFSGDd/xxKJQT+CXDOPxHi1W6JrPv2teW9dXL862sEhCk9zCLIXlldlW
	9iXOuc3FzVnBRBjPOjDRhzPdT0D2RE4H+sLRV7M0k9NITHxUUUmApVzWWaDqlo78M5w7ujrYYhEc4
	t8OGcMOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgOUi-0000000Djnb-0wBA;
	Wed, 23 Dec 2026 15:43:15 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgOUb-0000000Djlz-1ySN
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 15:43:10 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNCagw21662553
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 15:43:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=aMqQcTYBUWuVxtQpOAP6bd+I
	tex89DGAjafIZL5M4ys=; b=lOryuQoVSx968ew8PqfPNayO46W8U7xiDIFlm6Wl
	DVFwSbgnBTz098EC3sBJ211OE4CB37r/330NLO8u1lMCzj1qzucqcVGG7KvBXdx9
	UC60bf9BSjJB/f6CjqfTi0o+YHbUvepuffK2mnjhfZFdV7zzYVETBzB6W2qXBpfv
	SiwbBATcj1Dk5k2dRQXwTxizkWE2UlG6EKbUAsnlF74Lgsyu941vQ+4fHS6cPOG6
	CLlnbewnz9f541/UhY2bjDOlGwPNyy/SFUnrdxE6I+gOiMyzzUeaMPhddwM6VtjG
	AMWZqeCZdpFo9rz2MmLMEH+TCr/0XlxX4ML0XYjOxSaTSA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr8q1sugp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 15:43:04 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9534bc86563so343409385a.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 07:43:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798040584; x=1798645384; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aMqQcTYBUWuVxtQpOAP6bd+Itex89DGAjafIZL5M4ys=;
        b=f6b8dNFqhudznXCGQQC8Ngvka/txohDSBc4V8AK36gFtYqZB50G669nWS9dI9e6Jj3
         o7xpPBpG1SYNx8tDPzEkc6sNrEqCJSCL1OH687B2qAlL085eDemEzRUH05yD6qy1YPzm
         UzTCUE+5D/eGyl64vSggBjreAH/eY9IPxC7cFqpT/mWg8pd3BqaWk11mq2LseoAJ3Ezk
         YLhIhguCHzToK/jXzmG26GL/RSOkyWTlNNPJKS4XBqc9LudBteOrRig5W0mZg3rZP/P9
         Mb/xOrYaII6CLIjrWU0baumBTHHARfi6kWpIGjTVBHEns+MAqOWzhHvlnRJaE30Fu0Pq
         xYPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798040584; x=1798645384;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aMqQcTYBUWuVxtQpOAP6bd+Itex89DGAjafIZL5M4ys=;
        b=c4ldO3DVQBka3r+rT+G42kF3M2KHywNlqVNQp9N5pAIkn8oTCMa2hs64TxJnUiZsSF
         qRIYxvcIUDY8JFr8SXcE9vtruzdpFxWG0dJ9Z/ejpvzzzPFEGQW2Id/sF2Cb9SoYtcoz
         naUYcnsaj/M2Qgbe5qNB6izY4h9EJqG89qjZT2cyCGekIloBtByxnqhK9Oj0l4VtEKRK
         Ojb8g509DZtt9KxEqgNNcqTSNAl1fSUmZbY8HrJEE7f3DJXs1OB5Gz4+fdYA44mAO4Wy
         ya4LKIswRJHxyg0wT9yCKscfZKgGT/IQoEBXRKxR59eZTcAJ44RfUOOSC7rJuRir7k9c
         G8QQ==
X-Forwarded-Encrypted: i=1; AL+hErGi0OB5ypHx7X+cTCyOZm+nBlJ15fXGHPzN3o6KgiHmPSdzU1y835PqLgjok+PtUXPfEEKqAXIwT6e8scbzoplR@lists.infradead.org
X-Gm-Message-State: AB4q+uGuWcK10L82oZzW82RKBbH2koHKbZVqwa8hcSg3FpUtEa8Ak0N/
	UcGxzcKpiUd7Sg2rZ1hr6q08fcboBPWKB71Eoer5Yf3AFgtuPQZbhXc+ptgCQyERmbhxIm/+0bB
	io/QE7mxHcxo5KHyDIsPvCGczVOCqe5I2lduQ7YyzcGo488sRrRS1DvNGtA10IbssPfkrEccjN4
	hmgw==
X-Gm-Gg: AZFdTZfH2iHv/3s4fE74on3MIphd6utLSEAnslpO9o67RrdSJquXtzuJDqBgBFEbsP2
	fykgDfPcqqEgO0LAgVnxAxZXid5GysNzr85mi2aBMjbs82UA3+8zcookxCbnpJmmUyQ06vYe3po
	H7hz/SyfTkVZdfsvFBjyMOkE9UuQK4zbNcTiBP2/HVZE/qDEkvp1OtRIr8KVJGQAx4psq4zd+UM
	aq5Q6E84wCcXpllb2IHEpMqLwCUtTwc4E/2geAip9qEqd5FgXyV7aZlpla44XLkbnnL6zx5CmVv
	dTxWMAA1DI0hPitDixakiQbcZ1LDj/evZCTh1C/RjWZX4miGENIjxfBadnHTULEh0s4E3GgNBxF
	obo0B2OUZrco1MC6kSczlakN5Wm+O5P+90FP+SsCETyDdey5NqTqL8VYADCQkczldxPwAxeMvKm
	Q=
X-Received: by 2002:a05:620a:40ce:b0:955:dc18:cadc with SMTP id af79cd13be357-9562ce9a262mr986803785a.65.1798040583323;
        Wed, 23 Dec 2026 07:43:03 -0800 (PST)
X-Received: by 2002:a05:620a:40ce:b0:955:dc18:cadc with SMTP id af79cd13be357-9562ce9a262mr986796785a.65.1798040582599;
        Wed, 23 Dec 2026 07:43:02 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0d5ec9fsm360565885e9.0.2026.12.23.07.43.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:43:01 -0800 (PST)
Date: Wed, 23 Dec 2026 16:43:00 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Arun Iyengar <aiyengar1990@gmail.com>,
        David Laight <david.laight.linux@gmail.com>,
        James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH net v3 1/2] net: stmmac: Explicitly limit normal
 descriptor buffer sizes
Message-ID: <ayvsBKuOAvxendnx@lore-desk>
References: <20261221184837.3003136-1-wens@kernel.org>
 <20261221184837.3003136-2-wens@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="OHvua4lWxMKdNBPf"
Content-Disposition: inline
In-Reply-To: <20261221184837.3003136-2-wens@kernel.org>
X-Proofpoint-ORIG-GUID: 9BOQLVnMH8zsVefRG1eSP0vX55ryf6OL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2MCBTYWx0ZWRfX5TyAHk+DS7IE
 7f0ELec8wOI78l13jAjJw5cw0pfBerhhfT5mVyntyCPZunmqP51ZNFcbjwXpMwZXCYt2PcdNduy
 hNX4Sfrv2OJYxbwt+won7i/DQeOlpik=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2MCBTYWx0ZWRfX8QyF1lYFl8FD
 8ICfpr5wtfhl4j8F9zFf3/X6/D144X/7jTlCFUCx+agmGX7lZGASyzomeMdzPiMc+MAOJTgPs4P
 HMCJ7ofwMI2fjkE2kLrU+rPYVEwwDI6eFXnFtEMeqcZKc/sE86ZyMP5inL5KggPHUY7KKrpOH6Q
 OHAzGSrZtnPkMF/lshhjb0c6xt+kQKg2t0uKImYFluWSwIex8Ba2mj5/AJTyDgMS2riFUCO+Yar
 nk/A2aADEAdpxYdB80czxFU1IKlhblzioiRrqrRrFlisruR0QPoaQaGy+SBQEtnnbPfBRn+ZJlv
 g6E2lTm7+AN/SWpeWukdB5V9yjA3toynb7M3S2ty53Japg0o5P60MKTVtxJCQm5/35OqNmwSUJ6
 Xpv3KnLxHvRc2iEtog/Gmo9ESkFWZyKuykLjL9MXcqR1a5neXyNOGcfjQz3H9gKx+9ynlCq78V9
 roeGX0EPp6h2Xw1yk9A==
X-Authority-Analysis: v=2.4 cv=eZ6o7LEH c=1 sm=1 tr=0 ts=6b2bec08 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=yBYpec10AAAA:8
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=gOQt5rukfO3s7rVZKmAA:9
 a=CjuIK1q_8ugA:10 a=VyYEQGA0wTgbTrCw9MMA:9 a=NFOGd7dJGGMPyQGDc5-O:22
 a=zbxmTX4fiVD2UiCe4Dha:22
X-Proofpoint-GUID: 9BOQLVnMH8zsVefRG1eSP0vX55ryf6OL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230060
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_074305_660644_42BA4D5D 
X-CRM114-Status: GOOD (  33.52  )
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--OHvua4lWxMKdNBPf
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Dec 22, Chen-Yu Tsai wrote:
> Normal descriptors use an 11-bit buffer size field (RDES1/TDES1 bits
> 10:0, maximum 2047), and the DWMAC documentation [1] requires RX buffer
> sizes to be a multiple of the DMA bus width (4, 8, or 16 bytes for 32-,
> 64-, or 128-bit buses); otherwise hardware behavior is undefined.
>=20
> Currently, stmmac_setup_dma_desc() sizes normal-descriptor RX buffers
> through stmmac_set_bfsize() using BUF_SIZE_2KiB (2048) and larger steps.
> As a result:
>=20
> - ndesc_init_rx_desc() works around the 11-bit overflow with
>   BUF_SIZE_2KiB - 1 (2047), producing an unaligned RX buffer size. On
>   Allwinner H616 (dwmac-sun8i, 32-bit DMA, chain mode) at MTU 2030,
>   RDES1 =3D 0x10007ff (RBS1 =3D 2047) only fills 2044 bytes per buffer [2=
]:
>   2042..2044 B frames (w/ FCS) pass while 2045..2047 B frames spill into
>   a second descriptor and are dropped (rx_length++).
> - ndesc_rx_set_on_ring() splits buffers >=3D 2048 B by programming a
>   non-zero RBS2, even though the second buffer address (RDES3) is never
>   programmed for normal descriptors. On Rockchip RK3328 (DWMAC1000
>   v3.50a, 64-bit DMA, ring mode) at MTU 2030, hardware truncates
>   RBS1 =3D 2047 to 2040 B, writes trailing bytes to 0x0, and passes stale
>   unwritten buffer data back to userspace with CHECKSUM_UNNECESSARY and
>   zero errors.
>=20
> Leave BUF_SIZE_2KiB (2048) unchanged so enhanced-descriptor, GMAC4, and
> XGMAC cores are unaffected, and explicitly limit normal descriptor
> buffer sizes from their 11-bit descriptor masks:
>=20
> - Add a new macro for the 16-byte-aligned 11-bit RX buffer size limit
>   (2032 bytes) and use it for allocating RX buffers and setting the buffer
>   size field in normal RX DMA descriptors.
> - In stmmac_setup_dma_desc(), use either the default buffer size or the
>   new limit for normal descriptors without calling stmmac_set_bfsize(),
>   and remove the broken RBS2 programming from ndesc_rx_set_on_ring().
> - Replace BUF_SIZE_2KiB - 1 with FIELD_MAX(TDES1_BUFFER1_SIZE_MASK)
>   (2047) in norm_set_tx_desc_len_on_ring() so the normal-descriptor TX
>   buffer 1 limit is likewise derived directly from the 11-bit mask.
>=20
> Note that until normal descriptors either cap max_mtu to one aligned RX
> buffer or support multi-descriptor RX, reducing RBS1 from 2047 (2044
> effective bytes on 32-bit DMA) to the spec-compliant 2032 means RX
> frames of 2033..2044 bytes span two descriptors and are dropped by
> ndesc_get_rx_status().
>=20
> This patch was inspired by Arun Iyengar's recent patches. The author
> found the referenced manuals and reviewed the bus width alignment
> requirement; the patch and commit message were drafted with Antigravity
> (AI coding assistant) under the author's direction and review.
> Hardware-tested on Rockchip RK3328/RK3568 and Allwinner
> H3/H616/T527/A733.
>=20
> [1] STMicroelectronics STM32F4 Reference Manual (RM0090 Rev 22),
>     section 33.6.8 "Rx DMA configuration" (RDES1 RBS1/RBS2);
>     Intel Arria 10 Hard Processor System Technical Reference Manual
>     (683711, 2023.07.23), section 18.5.3.2.2, Table 192 (RDES1):
>     https://docs.altera.com/r/docs/683711/22.3/intel-arria-10-hard-proces=
sor-system-technical-reference-manual/mac
> [2] Arun Iyengar, "[PATCH net-next v2 2/2] net: stmmac: dwmac-sun8i":
>     https://lore.kernel.org/r/20261112-sun8i-emac-jumbo-v2-2-aca0cf23cf17=
@gmail.com
>=20
> Fixes: 48febf7e6476 ("stmmac: allow mtu bigger than 1500 in case of norma=
l desc (V4)")
> Fixes: 583e63614149 ("net: stmmac: use correct DMA buffer size in the RX =
descriptor")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> ---
> Changes since v2:
> - Leave BUF_SIZE_2KiB at 2048 so enhanced-descriptor, GMAC4, and XGMAC
>   cores are unaffected (no order-0 -> order-1 bump for MTU 2007..2022),
>   and define NDESC_RX_BUF_MAX =3D
>   ALIGN_DOWN(FIELD_MAX(RDES1_BUFFER1_SIZE_MASK), 16) for normal
>   descriptors in stmmac_setup_dma_desc() and ndesc_init_rx_desc()
>   (addresses Sashiko Low finding, per discussion with Maxime).
> - Correct first Fixes tag from 286a83721720 to 48febf7e6476.
> - Fold runtime reproduction symptoms (H616 RDES1=3D0x10007ff drop and
>   RK3328 RDES3=3D0 silent payload corruption) into the commit message.
> - Drop Maxime's and Lorenzo's Reviewed-by tags due to code changes in v3.
>=20
> Changes since v1:
> - Remove broken RBS2 programming in ndesc_rx_set_on_ring() and cap
>   dma_buf_sz for normal descriptors in stmmac_setup_dma_desc().
> - Switch norm_set_tx_desc_len_on_ring() to
>   FIELD_MAX(TDES1_BUFFER1_SIZE_MASK).
>=20
> Testing details:
> - Ring mode (normal descriptors): Rockchip RK3328 (ROC-RK3328-CC,
>   DWMAC1000 v3.50a) verified on unmodified kernels at MTU 2022/2030
>   with UDP frames across 2032..2047 B (RDES1 =3D 0x800007f0, RBS1 =3D 203=
2,
>   RBS2 =3D 0, RDES3 =3D 0).
> - Chain mode (normal descriptors): Allwinner H616 (Orange Pi Zero 2)
>   verified on unmodified kernels at MTU 2022/2030 across 2032..2047 B,
>   and Allwinner H3 (Banana Pi M2+, arm32) verified at MTU 2020..9000
>   (RDES1 =3D 0x010007f0, RBS1 =3D 2032).
> - DWMAC4/5 (BUF_SIZE_2KiB =3D 2048 unchanged at MTU 2020): Allwinner T527
>   (Orange Pi 4A, v5.20a), Allwinner A733 (Radxa Cubie A7A, v5.30a), and
>   Rockchip RK3568 (ROCK 3A, v5.10a) verified across MTU 2020..9000.
> - Compile-tested with W=3D1 C=3D1 (sparse) on arm and arm64.
> ---
>  drivers/net/ethernet/stmicro/stmmac/descs.h     |  4 ++++
>  drivers/net/ethernet/stmicro/stmmac/descs_com.h | 12 ++----------
>  drivers/net/ethernet/stmicro/stmmac/norm_desc.c |  4 ++--
>  .../net/ethernet/stmicro/stmmac/stmmac_main.c   | 17 +++++++++++------
>  4 files changed, 19 insertions(+), 18 deletions(-)
>=20
> diff --git a/drivers/net/ethernet/stmicro/stmmac/descs.h b/drivers/net/et=
hernet/stmicro/stmmac/descs.h
> index 0af819a98fda..f513dd2e72d1 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/descs.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/descs.h
> @@ -10,6 +10,8 @@
>  #ifndef __DESCS_H__
>  #define __DESCS_H__
> =20
> +#include <linux/align.h>
> +#include <linux/bitfield.h>
>  #include <linux/bitops.h>
> =20
>  /* Normal receive descriptor defines */
> @@ -36,6 +38,8 @@
>  #define	RDES0_OWN		BIT(31)
>  			/* RDES1 */
>  #define	RDES1_BUFFER1_SIZE_MASK		GENMASK(10, 0)
> +#define	NDESC_RX_BUF_MAX		\
> +	ALIGN_DOWN(FIELD_MAX(RDES1_BUFFER1_SIZE_MASK), 16)
>  #define	RDES1_BUFFER2_SIZE_MASK		GENMASK(21, 11)
>  #define	RDES1_SECOND_ADDRESS_CHAINED	BIT(24)
>  #define	RDES1_END_RING			BIT(25)
> diff --git a/drivers/net/ethernet/stmicro/stmmac/descs_com.h b/drivers/ne=
t/ethernet/stmicro/stmmac/descs_com.h
> index 9d1a94a4fa49..9ac37f53d556 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/descs_com.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/descs_com.h
> @@ -55,16 +55,8 @@ static inline void enh_set_tx_desc_len_on_ring(struct =
dma_desc *p, int len)
>  }
> =20
>  /* Normal descriptors */
> -static inline void ndesc_rx_set_on_ring(struct dma_desc *p, int end, int=
 bfsize)
> +static inline void ndesc_rx_set_on_ring(struct dma_desc *p, int end)
>  {
> -	if (bfsize >=3D BUF_SIZE_2KiB) {
> -		int bfsize2;
> -
> -		bfsize2 =3D min(bfsize - BUF_SIZE_2KiB + 1, BUF_SIZE_2KiB - 1);
> -		p->des1 |=3D cpu_to_le32(FIELD_PREP(RDES1_BUFFER2_SIZE_MASK,
> -						  bfsize2));
> -	}
> -
>  	if (end)
>  		p->des1 |=3D cpu_to_le32(RDES1_END_RING);
>  }
> @@ -80,7 +72,7 @@ static inline void ndesc_end_tx_desc_on_ring(struct dma=
_desc *p, int end)
>  /* The maximum buffer 1 size is 2KiB - 1, limited by the mask width */
>  static inline void norm_set_tx_desc_len_on_ring(struct dma_desc *p, int =
len)
>  {
> -	unsigned int buffer1_max_length =3D BUF_SIZE_2KiB - 1;
> +	unsigned int buffer1_max_length =3D FIELD_MAX(TDES1_BUFFER1_SIZE_MASK);
> =20
>  	if (unlikely(len > buffer1_max_length)) {
>  		p->des1 |=3D cpu_to_le32(FIELD_PREP(TDES1_BUFFER2_SIZE_MASK,
> diff --git a/drivers/net/ethernet/stmicro/stmmac/norm_desc.c b/drivers/ne=
t/ethernet/stmicro/stmmac/norm_desc.c
> index d19bf7ca4db3..8ce97a8fdec3 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/norm_desc.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/norm_desc.c
> @@ -115,13 +115,13 @@ static void ndesc_init_rx_desc(struct dma_desc *p, =
int disable_rx_ic,
> =20
>  	p->des0 |=3D cpu_to_le32(RDES0_OWN);
> =20
> -	bfsize1 =3D min(bfsize, BUF_SIZE_2KiB - 1);
> +	bfsize1 =3D min_t(int, bfsize, NDESC_RX_BUF_MAX);
>  	p->des1 |=3D cpu_to_le32(bfsize1 & RDES1_BUFFER1_SIZE_MASK);
> =20
>  	if (descriptor_mode =3D=3D STMMAC_CHAIN_MODE)
>  		ndesc_rx_set_on_chain(p, end);
>  	else
> -		ndesc_rx_set_on_ring(p, end, bfsize);
> +		ndesc_rx_set_on_ring(p, end);
> =20
>  	if (disable_rx_ic)
>  		p->des1 |=3D cpu_to_le32(RDES1_DISABLE_IC);
> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/=
net/ethernet/stmicro/stmmac/stmmac_main.c
> index 296ada1990f9..3517f1718552 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -4125,13 +4125,18 @@ stmmac_setup_dma_desc(struct stmmac_priv *priv, u=
nsigned int mtu)
> =20
>  	len =3D mtu + ETH_HLEN + 2 * VLAN_HLEN + ETH_FCS_LEN;
> =20
> -	/* Returns 0 or BUF_SIZE_16KiB if len > 8KiB and dwmac4 or ring mode */
> -	bfsize =3D stmmac_set_16kib_bfsize(priv, len);
> -	if (bfsize < 0)
> -		bfsize =3D 0;
> +	if (!dwmac_is_xmac(priv->plat->core_type) && !priv->plat->enh_desc) {
> +		bfsize =3D len > DEFAULT_BUFSIZE ? NDESC_RX_BUF_MAX :
> +						 DEFAULT_BUFSIZE;
> +	} else {
> +		/* Returns 0 or BUF_SIZE_16KiB if len > 8KiB and dwmac4 or ring mode */
> +		bfsize =3D stmmac_set_16kib_bfsize(priv, len);
> +		if (bfsize < 0)
> +			bfsize =3D 0;
> =20
> -	if (bfsize < BUF_SIZE_16KiB)
> -		bfsize =3D stmmac_set_bfsize(len);
> +		if (bfsize < BUF_SIZE_16KiB)
> +			bfsize =3D stmmac_set_bfsize(len);
> +	}
> =20
>  	dma_conf->dma_buf_sz =3D bfsize;
>  	/* Chose the tx/rx size from the already defined one in the
> --=20
> 2.53.0
>=20

--OHvua4lWxMKdNBPf
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayvsBAAKCRA6cBh0uS2t
rDZAAQDInL2S7saARybmhCUhCxFErIoT4gE7V/fn1bVRTeJ/dAEA0xsaeQNzCKMP
1wA3gedb/fgFItFJthJ2M7EFqwiDAgQ=
=ekIR
-----END PGP SIGNATURE-----

--OHvua4lWxMKdNBPf--

