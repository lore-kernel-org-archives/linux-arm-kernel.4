Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2906606A682
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 08:56:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uRuilFOY;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EZMJiE3i;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kHHU6nfB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FjIXAqzjMkL4fRni3IHi6c4PDolELWyeLIhum/FxFAE=; b=uRuilFOY6cN8Zu
	8SlfleTjZMBxX1urWGZ3tTJk3VAIPE26t+f27kDXxVDgg3EedJAmK2QiLUsoinw4K6H+bs24dsxxo
	OXvJiFH3K030U4W3ug+XaCN6ZTaona0C8+/HWxXP75wccb/BmzV7XPc+DEXpfj5Y72yGHRKRydd1V
	IumUp1eTFD0UQ2vy1MK+CwYNBb+L6ha9S1mTacCZnQXO8bKNXw6zOOgjLNA87BWdwFNMciZ8jK4PA
	znsIG7vhHmuwrzPiDR/d9ABTrhQhhYQbQwJQB55thKOdGh1DFcIn8gySveiUAsUAXKo6AzaEzm8KO
	5Z7+eaBSY3XQ85NqcKfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi6Wk-00000001q9I-2mAL;
	Mon, 28 Dec 2026 08:56:22 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi6Wh-00000001q8X-0Ywe
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 08:56:20 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pXUZ3243236
	for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 08:56:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FjIXAqzjMkL4fRni3IHi6c4PDolELWyeLIhum/FxFAE=; b=EZMJiE3iEO1Z8QWT
	RaLUcr0S+Kv+qLGmnckar5lai7bq8KPq0rqFnqhMB28RLk0DskTKnJN6qbjJeeiP
	nFMbsIIZjXpbF8FDvDp3Oa45AhilkGnAmPPIIWxZSXEvdegG00qGi8sSO6Odbmin
	pOqkyz6ljks1YZAefFcGmNuOZcmI1zFkvXLvDWqouVbpZeFu+7iikVGfCnfElH/t
	QEPCFI2nTmRIoklwuUd6HbRb74OiffpMyyAd0ffVO99ltU9pHRwfEzC7JNQgqnyQ
	cAWTNzy+9HC1BtFGYioSdSwaTf3t5s+Tel9QcTJKNYwWaU2Phzkwy4WY9n8mTcem
	N1R9IA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4hrmqjb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 08:56:18 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso4129200a91.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 00:56:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798448177; cv=none;
        d=google.com; s=arc-20260327;
        b=O3aJpyOn61baG7dv8TfDtuk8z9z8gc9NrKJABban+6Latw83uPB4COK6gMz8FAgiKw
         Fb+U5hxzfqj+fDthiZwWiYdu4QoSEgdd91NOphP/StjOXqIhKspejXFWXLkOwC7Wexoe
         T6eKAsGJ1f0EFjrmwZQaFNaZbPOJSLSPlSJG3s+PfQElCKfkHayxOw3JzahrQC2cwDcU
         J9Ci0gnliKD0LMR/Pz9qLqVB15lBJSGNbcPvzXjNT6/grmfeRWj+SEQzN97KyBVCERnq
         4TYmXUnjp1WL3FspcG+rwhMgVzdWJcHUnKTtv+aUnPR9Olu9c/AVVGLpB/6iYaRnl1by
         5rng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FjIXAqzjMkL4fRni3IHi6c4PDolELWyeLIhum/FxFAE=;
        fh=2sa18xj7q8ckEQk5YAWkwCBsCBfATrmv2EZERB/5jjA=;
        b=gh2/EIi2L9EmEZ2xCOPP7jbadtOv3WYDUSwfigWgTcSw5ZqSDJD2SEsnm3MHOjLQSf
         DciL/Xita5qKNOzGC3eORXrNEqqVVi6v8WB/tzchE2ZhK4TuUgT+bL3aI0JfCpKSUkGq
         RaF4R0zIH/sRJkaeHWCSGwzSLW9sd1ljL+FFP8i+j/4+rU0CL4jZdEDWVSZIK+M+JJvb
         r4UUkxWIcdhPi0mqAv3q89HL54RwUrn+gdQ/cSyaitjZ8II6nv68FPkNn19Rh1Xz9YBP
         i8BEI8N3eLIRO5PabBhoWMXytXOLp2FUwXAa6uC4wFwkZSIhpcc6wbOlZjyjEBH+vN8m
         12cA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798448177; x=1799052977; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FjIXAqzjMkL4fRni3IHi6c4PDolELWyeLIhum/FxFAE=;
        b=kHHU6nfBLarh3xvPhmIyrXjWUQ0xEUTxlcNwnWmOj+6rF50pTQRIBvXkDfFabBOHM8
         Ol9Zhi+0Gv+9ehkkNouueeZCHORyDSWK3slSWOv2lRk7AnQD8uGPQF7adrJQ1JnY/GsI
         vlj+7Y/mR9g+XCNg9+p7NZ+fWYx7lnwvK1KuP7PLMta9j17zyqrhyts8w8OebrGxOODf
         eGLHtVgAsB2OOzfwwraSgr/1n1B6rAybPvxao7MQYchJG0IVz2d18sl3D6RlpkbSHfxK
         uwmMtLi1zWXht5UDiBHSTiTdD1Ik/hpiYAoouBeeWGo7DJw+F5JOajEeOWKalf6mDzIi
         KD5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798448177; x=1799052977;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FjIXAqzjMkL4fRni3IHi6c4PDolELWyeLIhum/FxFAE=;
        b=fuj4qaC3jAfiGQxZOFQ7tOEVO7sBFcgS0iWQW3fXA6SQXxAqzgf0rD86DPUBi8+MQK
         EjadufA8Z6+wUS0SC17tlIh5/IEyCKHg2bU7PIJsQ8V9pTkrV/et4ckQfSOTAIXNUSi0
         g2RvgwmRt8ITaO4fTVZSV28Y3tkUMxLPWOSllQZ+mA0VrH3aZdPnFGSIF/e6UXcSSX3+
         3R7vvvNIkLWOL4MvVjghrTSrSL8VeTRtkCwxxBQVAqC5uO4Dn2DH47sfv363zW2pwr0h
         PIfngCyZebE6s49kTJ45pAprqyrTeBh36x3ppYrqBui7z+8dR5+2kmVpgxg9xFcz2oSV
         e5lQ==
X-Forwarded-Encrypted: i=1; AL+hErH9xbCNi0BN7RfmNySaoSJLCNd8/8MxfpF07FAfuRWkmvx44tvqtsbwC5Ydf48Hw7MPr8pk3ddNMg9+OHAw7QmZ@lists.infradead.org
X-Gm-Message-State: AB4q+uHlahU5EBqoawy7YkaP2cgvU1eMt42QLI/hWF+BpbjFGI/TPCLl
	UGDS6VvL4iaoQm5EIBycZUuD//GB2VN3iAx04DHVYZm/UHvjCijmxcUG/7pfl2Xpu8vLX/pK2EG
	qzh+ckjR9Z+23H4SmvIpH2hXLyN6kUAOZOzDjfbLedgjQ/PiML4ssWQ32ijPdAEsj4DMsSjauFe
	kAjfq71NeNgUs5H/RsRHZiWYHukbFhD8z3GApC6btc11Txd+Oj79R8
X-Gm-Gg: AZFdTZfX4DD2XT9YgPPjbpBvrj2BJpYJgbi+6re2vZRAmvRYkEfD1wQfCddaDlAYuLf
	TU/x10BTN5uYGyR7Nq7zP28evhxC77yd3R7ysOD8vyXofXU+TobfQa8p5t6FvF0/0nbgbgWbdRZ
	Dmi5b8aGL3oBQHRCee8v8OEJpdpbw+hyDZ/MKC/mUSqWZUVs0xmaJ+tTzT04BdrEvtrHCk
X-Received: by 2002:a17:90b:4cc4:b0:3bb:7615:16ad with SMTP id 98e67ed59e1d1-3bbbb7c3c37mr14626635a91.38.1798448177484;
        Mon, 28 Dec 2026 00:56:17 -0800 (PST)
X-Received: by 2002:a17:90b:4cc4:b0:3bb:7615:16ad with SMTP id
 98e67ed59e1d1-3bbbb7c3c37mr14626624a91.38.1798448177030; Mon, 28 Dec 2026
 00:56:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com> <20261222-qcom_xpcs_nord_emac-v2-11-8c0578d96f8a@oss.qualcomm.com>
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-11-8c0578d96f8a@oss.qualcomm.com>
From: Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 16:56:05 +0800
X-Gm-Features: Aa3M54olIrouEaMbNjVMhLWYArHHaqXT1E35apTXOl21XwxxkPjxqXOsbT_2p2E
Message-ID: <CAFkd8hssezaAwAaV8EpObRsPYKhL+Rs++WjZJOhc4b+T_Jqc5A@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v2 11/11] net: stmmac: qcom-ethqos: Add
 Qualcomm Nord support
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Serge Semin <fancer.lancer@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Eric Dumazet <edumazet@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>,
        linux-rockchip@lists.infradead.org,
        bcm-kernel-feedback-list@broadcom.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=OfoNnRTY c=1 sm=1 tr=0 ts=6b322432 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8 a=JN-hf5tXmoubMetvxQEA:9
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: dwYyV1nwxfhGLBoGq4t7Gg4rgv--_qrR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzNCBTYWx0ZWRfX5Eg8AyhjYU3a
 pH2qIALyy9v8eJdkDvwdD3wgIWS/fMK7T99dAjGBDyjptHCJ340R9KKCATrHIPiAW841TD9WWHh
 iBOYkB7+GWLgtn6xKtZBlA0M9/Tm3g4=
X-Proofpoint-ORIG-GUID: dwYyV1nwxfhGLBoGq4t7Gg4rgv--_qrR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzNCBTYWx0ZWRfX34rZI+yUY8k1
 OzKswSc+IGfFJsXqCXl+mZaXLEolUeziyWC0Ogm5uNi76R4I7rs9rWoFvX7cn5fNOD8K2vlHBjn
 iT+erJYMqtqq3u2qLpduCuBAi3Kr/mZAAVvR7/j4VnjJ2a2woHE3uGFt8IDMVekp0hhOGSpT0dq
 rLElF0+PWC/KPynB/7icpDfEqBE4T5q0cbeFhg0YYxl3cBQlEx33uv2g+hDIdJCX/d80Vzpp/Il
 kbtMXyNc8JPgZSZpxMAtXyaBSIFlk3F6rNjfuInidUlLpYuJbI/0T7WweEyvVYpGkgjb3c+yNzs
 jMrR5+G8WQLde8V9IMxvQHL+wM3ZogFTyqzGwHGqgktYkS8L6j2HZrk3o79giyN4MrdXr1OMlHy
 l9bISPjVwzeJoAPlkZBmE9oTr1qNq7/nBAilcNlYwL3aTNhLcJYs8C/EGrEOfxdHaGU5xpF0qBR
 alwpQvJR4NLAI1Yu0aw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 impostorscore=0 spamscore=0 adultscore=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280034
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_005619_183064_9C07B8D4 
X-CRM114-Status: GOOD (  19.78  )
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 1:22=E2=80=AFAM Mohd Ayaan Anwar
<mohd.anwar@oss.qualcomm.com> wrote:
>
> Qualcomm Nord provides two ETHQOS controllers based on the Synopsys
> DesignWare 25GMAC IP.
>
> The Nord integration uses platform-specific MTL queue, DMA channel and
> timestamp register addresses. Add the Nord platform data, describe its
> register layout and configure the wrapper for the negotiated USXGMII
> speed.
>
> Add the platform-specific loopback control needed while the MAC is being
> initialized, and configure the Ethernet SerDes for USXGMII.
>
> Disable EEE since it results in an unstable datapath with the AQR113C
> PHY on the Nord RRD platform.
>
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> ---
>  .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 182 +++++++++++++++=
+++++-
>  1 file changed, 177 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/dr=
ivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index 8ae1fe3beffd..11fe754de03b 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c

> @@ -947,6 +1111,10 @@ static int qcom_ethqos_probe(struct platform_device=
 *pdev)
>         case PHY_INTERFACE_MODE_SGMII:
>                 plat_dat->mac_finish =3D ethqos_mac_finish_serdes;
>                 break;
> +       case PHY_INTERFACE_MODE_USXGMII:


 USXGMII needs to default to phylink in-band mode on Qualcomm Nord.

  Without default_an_inband, phylink selects MLO_AN_PHY and disables
  USX_AN on the AQR113C. The PHY still reports link up, but ping does not
  work because no packets are received (RX remains zero).

  Setting default_an_inband makes phylink select MLO_AN_INBAND and keeps
  USX_AN enabled. RX and ping then work correctly.

so
          case PHY_INTERFACE_MODE_USXGMII:
                  plat_dat->default_an_inband =3D true;
                  fallthrough;
          case PHY_INTERFACE_MODE_10GBASER:
                  plat_dat->fix_mac_speed =3D
                          ethqos_fix_mac_speed_usxgmii;
                  plat_dat->mac_finish =3D ethqos_mac_finish_serdes;
                  break;

Thanks

