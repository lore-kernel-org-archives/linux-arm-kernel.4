Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7339D606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 20:50:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PLQLRTpF;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IOuALWqu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I8kY3+Lt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=i5BsNHWQKd4qxCM3tuZupsRrfun+0dMyjRJSlt3ocwc=; b=PLQLRTpFg1mXiUcoUszAuUkcKH
	kD1BXAHtKX8Spu5le8oDVlOSs0KlEtW7lAeOt7z8BARltIclqftxT9+yCOamfBVX0UJZGspacrTaW
	4YSfAY4mGvoURVAI1z6+1DHsyV9aulTwkaw4Nd2hdMoHpkRg+EVWRJaPcIUR8r9RceECTPwInPZwK
	FhpqilCNOfalTVMvd4H0iuvmYCgQf4h6ashrnYBTYmgrNfy7Kt9Ry9wZETAxY8mrOjYriK3XjkCGG
	iuUT+siQf3t/2Ur9PZXrd3yAvvS5s+9lIqUlIiUvUs+UqL4FsZo57EsTxwlWLKoh5wSxhH2KV8Eti
	2XCHM25w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaff8-00000007Hfl-1qax;
	Mon, 07 Dec 2026 20:50:18 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaff4-00000007Hey-42dz
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 20:50:17 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVYss1289774
	for <linux-arm-kernel@lists.infradead.org>; Mon, 7 Dec 2026 20:50:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=i5BsNHWQKd4qxCM3tuZupsRr
	fun+0dMyjRJSlt3ocwc=; b=IOuALWquEQJrQxhNCF/hmp/XaUFWojksAquPb4nH
	N1g4ztmzTzxsSlb+V+A+FDCbqk0avi+70O103KqwOxV9GF9bBG8bqo4ssTJZIxxf
	TV0WB1yR45m78fQaqa1I971+HlNMOWKiLnZAKNxPbR3am7wHOx01wnRLRGoIkVRL
	OfCDA7kjrcEg1zWFFS/ZUz8ILOkrzfUALrB8fUTKz068CJ9GQr0LVsjc2v2YxeSs
	5MbRleHDi0397+EFdgok7iF6r3p3VqZs5qISXx0Zs+8E9gZAvCjfbvc0wO259wxk
	JhL88ZwHm33yDH/loHHeWHJhUK9FTFY9EjoPx5dU0gKgWQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8jx3w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 20:50:14 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a7d3639e1so627645485a.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 12:50:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796676613; x=1797281413; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i5BsNHWQKd4qxCM3tuZupsRrfun+0dMyjRJSlt3ocwc=;
        b=I8kY3+LtmuimG7JzwsOntjJHgzzAabdZIlxteoeqnWqweYkYEQaF4LyXlFBs2uTjau
         aKyj/MsXQq9cd+SQMUo3HguoTS3RLtiO9GTOlkuVXST5USavKRIkR+5zcEvER9Ev8bkP
         A3XllXxU2Jgl22ChL1x5VSve/ZExemksz5Hze5pcguFPH06tDu5rWn5SV+vrbpUp2JNI
         gNE8YF8czWdt/y9dGTo0toOXuVIZF0jbhIWHGg+tCsT6AcsP5q2KJOwEAfcF3rMo2ugM
         /YUgb9+lMlxKp10uZNA99m6yjSEb7nI8G5RfIzTVS6/4n7A61ZfvC/qqMZ8jk/57u2LI
         bBBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676613; x=1797281413;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i5BsNHWQKd4qxCM3tuZupsRrfun+0dMyjRJSlt3ocwc=;
        b=aM/Y10PSun6wH0igqbVgUGKPYnWMPtFQVhaw00M6/RlQzJKLhwVWHEXzIMC9oeEBi1
         rXvaqm6nJQQl7ihJLGS5FMr5hniHMcXGQwJ3fo+JRiXDGVGcMQVdqZSisr/G7HGQbbol
         dt74m28lgUmNrY8YUlSI9YOyzo7fSRCbPqqhIjCaCTuaz2AEljAm0U1l5UR6o7CpqRgk
         WQhVwIE8Ug5UNh4ywpvCHQTu53N0QITz0LKoonpSXSUW4Do+/6iW3Wrafrp2RKbwJ3tw
         k+Q2a5gxfg6Hgh43eXV5SL8rALiBfmsROn1lT9deqOZbL6u76/YG2tRezUnnGfuwfY37
         p9lg==
X-Forwarded-Encrypted: i=1; AL+hErG0prqHGzqT8DOEdyrijRFbx9tT9pWIdT5KcXXBp4+UKhyrPzGWfEVx8zwC10bBxW9N9XMUrtegrXp/34r0DWzd@lists.infradead.org
X-Gm-Message-State: APuU4Z9bNyerT4qnv/m8fDx6LeroUk3w2/y9BuVud95UEWDmLsXJZeZm
	K1mhXoWy8MRvmIUAvMDU79QFT++OnKCGQuxu+APChrk0VkGRBFpLdpDk/+ZYNWu6X9mGQiDPX5A
	L8AW09jM7KrfkJJt2Z8O0A7gA6/61MjUVhDQrszRa+wGEdzIBLFz+CWNGUX6nVkkVkWlyr8IBXR
	1Mdg==
X-Gm-Gg: AZFdTZf5MnYRsFikSp4Q8qNCwQqsvVfRhohOJCP+1A1ifyivLE/b+ehosJa0qI0l1ug
	d6wSeGEuxj2OeeZnUwIGTmuCW3EzIVCipBYR23lIreSDwfOz1ZUaTl/KsWyLFbTI44TN7JhFUHZ
	j2Pqu31p4pszJ3etDJWqyvbT4XeugqVKHoOdeBOWlGEtTYiZB5hEBIw8URcJolgNoPXRzT5Zgw9
	TYS6av+nKG4vtzYiFidOAaMhPd4CVUgJFKDTaAOeUvSDrC/UqXJmUf6qerbkLCbMvcLGR5Wo/s2
	i5vowscqz4jtBcpIWlNKDiiBR4jaEa+GoiRJoljzCUIP/SyAyvPeoQT/4TShq7OTagGlNwgVdS4
	uEutAt7j/i92nV83W4MBQQJ92jypM08eU+khTY1VNYC6xCaYVTRohhfaTk0aY
X-Received: by 2002:a05:620a:6606:b0:93e:f0b9:505a with SMTP id af79cd13be357-94a82e044dbmr1530298585a.58.1796676613004;
        Mon, 07 Dec 2026 12:50:13 -0800 (PST)
X-Received: by 2002:a05:620a:6606:b0:93e:f0b9:505a with SMTP id af79cd13be357-94a82e044dbmr1530293585a.58.1796676612371;
        Mon, 07 Dec 2026 12:50:12 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f52187esm1009251585a.41.2026.12.07.12.50.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:50:12 -0800 (PST)
Date: Tue, 8 Dec 2026 02:20:02 +0530
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Suraj Jaiswal <quic_jsuraj@quicinc.com>,
        Serge Semin <fancer.lancer@gmail.com>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Subject: Re: [PATCH net 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
Message-ID: <axcb+QdZaybgs5BP@oss.qualcomm.com>
References: <20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com>
 <20261207-safety_fix-v1-1-ff8edc23f44c@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207-safety_fix-v1-1-ff8edc23f44c@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3MiBTYWx0ZWRfX9OVUn7gboLvR
 xsh65LSUNlv6nURgvPIU4VADGx68s5mzD5wtBvV2YQAqtHGbsIzwxq0DNYsqovPf6i9stTqzDqo
 RvLBVYjjuV5cx2W8uZ7pKLmodpuPJy0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3MiBTYWx0ZWRfX3ONfiL63Fa5n
 hCL9IMsUP8Q7CoTZ6X1+ZWX87IVBIrtI/z5fwK2+K3p+kHv0YuRljUHzGdNgaIDK5zTsjHkCWNi
 DQ0pqdtQXA8o8B64ay5DZVgEruZ0bPB3ekika6W6SJfF2zO+t8NIJppTGvVR5tcRnHWMXTYeUYb
 0KWt4nIP8xRbMXJaoMxhNeGGHvhKEE1+sSiwDtRYepQWljDJWL1hQc98jwhQu0Cewd4XA1hvOqs
 nv7C/laIcRkhYpOTlKjrNoTt8j0Jna4i9Y19sRnMMfhQ6lYH0fAvddmmMAd7zevyr7lBPs0aflD
 NygWL+WYKjsUgwwNz9+LtjBTARXQspXPjFUu71HoHAaBbjSL93oHuVzhmtb96sjNZ/TreTNiYS7
 XS0AFGAzVOyTokc2kX+nB/Ro24CT3x+6ZZqGlrjAG/C55d9I+TO9sd2pvW5PtiZDZMWiBt73SOH
 mSdcv1ldUtbvOPJzVFQ==
X-Proofpoint-GUID: Le0pxsuFwdhThvVVsG0LgvF56gRO98P5
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b171c06 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=erMLwNnyjgJoOvcj8G8A:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: Le0pxsuFwdhThvVVsG0LgvF56gRO98P5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070072
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_125015_019228_3DA326F3 
X-CRM114-Status: GOOD (  27.99  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 08:12:46PM +0800, Hongmei Xu wrote:
> After a functional safety error (TXUES), stmmac_reset_subtask() performs
> dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts down
> the SerDes. When dev_open() calls stmmac_reset() shortly after
> serdes_powerup(), the external PHY has not yet recovered its CDR lock,
> so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.

Can this also be reproduced by a rapid administrative down/up of the
interface, or is something specific to the safety error required?

> 
> Register a fix_soc_reset hook that enables SGMII TX-to-RX loopback
> before each DMA reset, providing an internal clock reference independent
> of the external PHY. The loopback is cleared by ethqos_fix_mac_speed()
> on subsequent link-up.

ethqos_fix_mac_speed() used to disable loopback, it's now done by
ethqos_mac_finish_serdes() which is called by phylink before
stmmac_mac_link_up/fix_mac_speed.

Was this seen on the current net or net-next tree?

The netdev bot already asked, but please share the tested kernel tree,
device and steps to reproduce.

> <...>
> +/* QCOM GMAC4 DMA soft reset requires an internal clock reference (SGMII
> + * TX-to-RX loopback) when the external PHY clock is unavailable (e.g. after
> + * a safety error brings the link down). Without this loopback, the DMA
> + * reset bit never auto-clears and the reset times out.
> + */
> +static int qcom_ethqos_dma_reset(struct stmmac_priv *priv)
> +{
> +	struct plat_stmmacenet_data *plat = priv->plat;
> +	struct qcom_ethqos *ethqos = plat->bsp_priv;
> +
> +	qcom_ethqos_set_sgmii_loopback(ethqos, true);
> +	ethqos_set_func_clk_en(ethqos);
> +
> +	if (priv->hw->dma->reset)
> +		return priv->hw->dma->reset(priv->ioaddr);
> +
> +	return -EINVAL;
> +}
> +
>  static int qcom_ethqos_serdes_powerup(struct net_device *ndev, void *priv)
>  {
>  	struct qcom_ethqos *ethqos = priv;
> @@ -951,6 +970,8 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
>  		plat_dat->serdes_powerup = qcom_ethqos_serdes_powerup;
>  		plat_dat->serdes_powerdown  = qcom_ethqos_serdes_powerdown;
>  	}
> +	if (plat_dat->core_type == DWMAC_CORE_GMAC4)
> +		plat_dat->fix_soc_reset = qcom_ethqos_dma_reset;
>  

Doing a DMA reset from the glue driver feels a bit hacky. I would like
to get inputs from Maxime and other STMMAC reviewers. From what I
understand, the fix_soc_reset hook is used by dwmac-loongson and
dwmac-imx as they have specific delay/reprogramming requirements, which
is not necessarily the case here.

If the missing RX clock is specifically caused by a power cycle of the
SerDes, could we just re-enable the loopback in
qcom_ethqos_serdes_powerup()? That should remove the need to override
DMA reset.

	Ayaan


