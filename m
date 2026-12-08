Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3009606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 04:22:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Dupe7HMQ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bcGWqEqh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BVXT+yYN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=r7qtxOUlHbbZ+1MWo1xgM0w4msOk/W/aIe4dvE19Pus=; b=Dupe7HMQ8amxEA
	8pYA8Ms18d3Dl8fRlquimCUuS2yKA2nFgsh+7u0CF//EX7ZxB57jpLmjf9L9MI/TWTK1xlrbNnquO
	CTQmXxCZZ1thskOt03j14C0jAy+zGuuAxdb7WHe0S2Jx59TPTSyiIhto2TQZcZFPMHy+RSJv4Cieb
	mNmO54XmOi/IRq6EaJrIvtJNQkcfrP5waKE/bbgKwGmQNwH6eQpgS/9NjYvjsB+QPWOFurcdEJGLi
	gkClgPpnd1DwjTcqJOj+Xz18BG5KseSwH7tCZ0hkFDXbsHA8jajK6UMOkBydI7aW4axtPiZ9pAOtC
	Jbbpbwzm+urfQdfVtNqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xamit-000000089PK-1dNA;
	Tue, 08 Dec 2026 04:22:39 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xamiq-000000089Oy-0he9
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 04:22:37 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDLXv4098356
	for <linux-arm-kernel@lists.infradead.org>; Tue, 8 Dec 2026 04:22:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r7qtxOUlHbbZ+1MWo1xgM0w4msOk/W/aIe4dvE19Pus=; b=bcGWqEqh7ldK91FJ
	nWeerhN2mjisnuQKzWyE+P9mN7hWTxrWwiq4OLAsr37erH8fyAZ1rDQ+OetrmGW8
	DPWhvoeTATk7u66DoVF0ba9cON8Y69b0cciDmCosZ62O+XXBMA5a4IEc+E3WUt+L
	E4QMftXEzsFN7Ds0dnRBpYwLcCfMWtPNjhwpygVxU0mHlJuugSiQuwQDvERBdzZE
	OfzEelamdZHH1o16DA5EMLnuRJeGPiQDzfG1uDPSolnbenesoc05mEFoKOMv5O/e
	eNul3W7PYEuSRg7/Yw5f0KB6xsZluIzcfddbolb34461zrtg0q2cgzb1bLsm7GKq
	4tn9tg==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fh5g8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 04:22:35 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-6756044f260so1081281d50.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 20:22:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796703755; cv=none;
        d=google.com; s=arc-20260327;
        b=q93imBJsbz6IpBuer3fDpLOncIi5gg+S+vOW/y4JBOUm09bdnauij3q19W/JNzVgsP
         VTZFOWykyNKEI/IbLf5W5JZjdGUpBfCRDf08o6t7+OZ9SoDBUPR6xF+mUhx3h7pHX2wY
         nEHNlveY11i65vMM2GlnTshyg9Yw1ynh/U45qmnn4iA5X3YIH9x15iSLagoBOi6nlI01
         PUlK7ypXXZvUvT2GxNQZIxB5mk++FnjTfet76YLL5YGJ8WUJ9z3aVcpcE5rMazWXlX46
         2itip5bI1b6oZomCgSU/lSMl+sZ09u9dqmbmKEJW0ooBiGBBGv6hAaFIRlMo4v1NJf8e
         Pl4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=r7qtxOUlHbbZ+1MWo1xgM0w4msOk/W/aIe4dvE19Pus=;
        fh=Ohwy+xEZR581yoG1Ripg+shUGsdcrZ0rz4BMLQggcoA=;
        b=f1Ept7F6bIWweHHTgiFn2LwN3ATLAAAzC+zDLzGOw/ID7Gxp+iA7mhR5QvtrgnkZaJ
         GxkTsnMTkyV3bTtZe3wikHETOQxqfTA9kRtsrVB/YeZ+ip9oxoumUmvWOjV5t4twl+Ax
         ywcCb3ZRVkFCLXyP5vMyS1KXfDKHKupAVBg7fof+jChqaWJCZNrQ2sWkcZx7NjBJ7UWd
         beUmK2pRHVl5QW0InWHJpWiSXr9NpsRNp7ddXSqLd0vsY8VLWhld4K8IRW5zvme2PpO7
         3+9MXMRosVGVBS4lJHebnXEgsyKBf0tz44a5hC/rhYLtLlcOlXfPvwS1s9PcoC2BQ08H
         CEMA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796703755; x=1797308555; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r7qtxOUlHbbZ+1MWo1xgM0w4msOk/W/aIe4dvE19Pus=;
        b=BVXT+yYNnrhV5FljbEj+Exu4HX7sdnxydY1rE5gtbfXkS01nPyh4KXIeEFxwJweEDi
         lfFbDvKVDkmOyJQbheKYnJ3+DY68/RohrwT4uMSuNdnjUCBH4OoX43erGmOYOuQ1o6Cs
         TFs/j8GSYOHcJzlkifwbjCQBdnXiEU1WjoSWVeaF7YDHCLVlo0eKY4tzPANkyS433JAl
         LYNxEmuv+l//km2jur+HfsCz+B9TFPHXcZkB8sfxhY72RRZFWXXgQtNsoAQMWIdI7kdQ
         rxtv388eyBg12ndvi67mrUkgl6FMBb42mcqN5HCUQgyAlZAM7t+1X/F4XVQiG+7exe8d
         saxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703755; x=1797308555;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r7qtxOUlHbbZ+1MWo1xgM0w4msOk/W/aIe4dvE19Pus=;
        b=WRsAS0weoaMNG2KaXwdYuhlpYGldfU0aWi/V7Ybim5uN9A634EK45gdjFxtF7wbhqN
         FejPVfC+yC+yBQLV2IpQkiQ7K/Y8+xCLf5AVBX805Cvnqt91uJSym+WQ0cUtwzXOqC89
         Nsd73QUOdavNWa2OKqZoygD+Mpzzs97HzEPHHv3qlzF5IuvdbuQXIk/tSRwzi6rNf3jy
         3GOZmELR/O9xVrPFrRLomcm9yr41rRNFv3mM8NsqTIV55NP0t9TIr45I653VIHDupZFn
         JEbh1y3Gl0suNDupIiMiy6LILB67TJBrHsa2wqukbgRqgO+9fMg6Sa9ADw0aSAfAIakd
         T2oQ==
X-Forwarded-Encrypted: i=1; AL+hErGv7psK2Wgn+a/qMS+NZITxj0tpO+Lc7TTKCNSMQAuGHfrJFsvs9YJom1IKjqrKOQpX2V0Lx76LBOKGAT3POe7m@lists.infradead.org
X-Gm-Message-State: AB4q+uGaOPpOhhRptRtSNMp0LuxDbo4LIWciaRoIfjpJy8FnQIegPuRV
	foepmV7E7VjnoPXFchEARvdBERUueQsH8X+E1yKN1Ts4TQDeRrQfS/Eexp+G59IfuqemQ/APgtb
	ScoTUYXQUdtQaEkSNvC9LhXqeTl1bFDUuGtAW4rg/7eaHs/6P8oo+iR+2SN646OO2m2ExunFq+9
	A2ixPRpQ7sITOi0IJgGCw3Vs+CnBRu0mfT2vfEDI+nkSFEgHiKI/Au
X-Gm-Gg: AZFdTZd2OVW+CtUPY+REQdXX7TsLeHIo8g+vyyabD1byoVX4nbYd3Hgw7mHkl7MIDPv
	m4Oc/w+Bj6Ph9ubLn9noEwtiecSA1fuJpe020ZZgJMjyYNl1BB0fLqiBZYDepkq4yZT4E4DZEyU
	5NHE++pox0RaqF8haJsdBiTKJoezrSzo5ryNWcHh1heAOmMdgZXwi3Pz66fA==
X-Received: by 2002:a05:690e:1448:b0:67d:e460:78c1 with SMTP id 956f58d0204a3-6801839954cmr1014614d50.24.1796703754732;
        Mon, 07 Dec 2026 20:22:34 -0800 (PST)
X-Received: by 2002:a05:690e:1448:b0:67d:e460:78c1 with SMTP id
 956f58d0204a3-6801839954cmr1014596d50.24.1796703754334; Mon, 07 Dec 2026
 20:22:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com>
 <20261207-safety_fix-v1-1-ff8edc23f44c@oss.qualcomm.com> <axa8vGuT8jK6PY9o@lore-desk>
In-Reply-To: <axa8vGuT8jK6PY9o@lore-desk>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 12:22:22 +0800
X-Gm-Features: Aa3M54qMqRd-aODn7MyfFqPeMtMmBS_MmjlRU0OHCfTC5FlproyVnr-a8P6Z9sU
Message-ID: <CAPTcHHTTgTfh-rMZD0CUaiUmYJGyDaEb+NrC6n--WoYPb2qw5A@mail.gmail.com>
Subject: Re: [PATCH net 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Serge Semin <fancer.lancer@gmail.com>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: K0B1mOy6ihi7FsYVoBZ9oieRAF3SOQP-
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b17860b cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8 a=ROV0GIbgJGAQjm663cEA:9
 a=QEXdDO2ut3YA:10 a=Epx66wHExT0cjJnnR-oj:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNyBTYWx0ZWRfXyN90fOHNU9zu
 znjamS14hrxR8cMeF/YpvFMpKw0I2KDPcytrmQN8PETr8pXMOMKsRtJxrmFiUAXTCTfmmvYQJb6
 mVuHpZB8YScfJ212+6JOHSJlLxzwUS8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNyBTYWx0ZWRfXzIJlVcXGlRFL
 b4L9NR5hedOPSx74mDiYaXkchfTdQ/a0LilmsncoCyZ05ryhHML6QKKz/gyDHLsLlXP+SlvI15j
 fjt7gd4X2sFmZNmeH3g/HXzwjdUA5c+yBHVr0rX5D7RsVfSOM7vdkd4KiAExlV9AdpwiLoQJVD0
 dKTqRvUQ+JlSWJS52hVykdWrC92jSGcJzp5ZlqOYcLqezCoidoToGbEmLDmg/ObmbI9KvrHrpi8
 dyv+cAcbLALAwOW1q6/zZSVal/GUduhrJaGXdHp+SON8lbFNNB/ruv0Vt8GIdr7lHzIN3/Xm/ce
 jsudIx22McKLlFIfl6DfKexebsnh4YaFvzKafMKXMApyXMTSmQN4IOcwwLx6TfYyMtB+bqYwGpO
 LUqn9KQwLKvAeEjyAWko6tCPyQIG0AL7FtuBbBbP64sVfFKMpEJZJv5z+fPCWAld03zU/kMDsiz
 Dem1tUETeUAyvPNLDag==
X-Proofpoint-ORIG-GUID: K0B1mOy6ihi7FsYVoBZ9oieRAF3SOQP-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080017
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_202236_212842_CB95BC49 
X-CRM114-Status: GOOD (  34.10  )
X-Spam-Score: -1.5 (-)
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 10:03=E2=80=AFPM Lorenzo Bianconi
<lorenzo.bianconi@oss.qualcomm.com> wrote:
>
> > After a functional safety error (TXUES), stmmac_reset_subtask() perform=
s
> > dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts do=
wn
> > the SerDes. When dev_open() calls stmmac_reset() shortly after
> > serdes_powerup(), the external PHY has not yet recovered its CDR lock,
> > so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.
> >
> > Register a fix_soc_reset hook that enables SGMII TX-to-RX loopback
> > before each DMA reset, providing an internal clock reference independen=
t
> > of the external PHY. The loopback is cleared by ethqos_fix_mac_speed()
> > on subsequent link-up.
> >
> > Fixes: 5c2215167d12 ("net: stmmac: Add driver support for common safety=
 IRQ")
> > Co-developed-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
> > Signed-off-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
> > Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> > ---
> >  .../net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 21 +++++++++++++=
++++++++
> >  1 file changed, 21 insertions(+)
> >
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/=
drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > index d24509a4b4d7..e1c8451d5371 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > @@ -632,6 +632,25 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_p=
riv,
> >       ethqos_pcs_set_inband(ethqos, interface =3D=3D PHY_INTERFACE_MODE=
_SGMII);
> >  }
> >
> > +/* QCOM GMAC4 DMA soft reset requires an internal clock reference (SGM=
II
> > + * TX-to-RX loopback) when the external PHY clock is unavailable (e.g.=
 after
> > + * a safety error brings the link down). Without this loopback, the DM=
A
> > + * reset bit never auto-clears and the reset times out.
> > + */
> > +static int qcom_ethqos_dma_reset(struct stmmac_priv *priv)
> > +{
> > +     struct plat_stmmacenet_data *plat =3D priv->plat;
> > +     struct qcom_ethqos *ethqos =3D plat->bsp_priv;
> > +
> > +     qcom_ethqos_set_sgmii_loopback(ethqos, true);
>
> should we disable sgmii_loopback at the end of this routine?
> qcom_ethqos_set_sgmii_loopback() is disabled just in ethqos_mac_finish_se=
rdes()
> but any failure between fix_soc_reset() and mac_finish() leaves it enable=
d.
>
Agree, it becomes a pair, enable/disable.

> > +     ethqos_set_func_clk_en(ethqos);
> > +
> > +     if (priv->hw->dma->reset)
> > +             return priv->hw->dma->reset(priv->ioaddr);
> > +
> > +     return -EINVAL;
> > +}
> > +
> >  static int qcom_ethqos_serdes_powerup(struct net_device *ndev, void *p=
riv)
> >  {
> >       struct qcom_ethqos *ethqos =3D priv;
> > @@ -951,6 +970,8 @@ static int qcom_ethqos_probe(struct platform_device=
 *pdev)
> >               plat_dat->serdes_powerup =3D qcom_ethqos_serdes_powerup;
> >               plat_dat->serdes_powerdown  =3D qcom_ethqos_serdes_powerd=
own;
> >       }
> > +     if (plat_dat->core_type =3D=3D DWMAC_CORE_GMAC4)
>
> I think it is always true, core_type is set to DWMAC_CORE_GMAC4 few lines
> above, right?
>
> Regards,
> Lorenzo
I also see and considered this, currently in upstream code the
plat_dat->core_type is fixed to DWMAC_CORE_GMAC4, but later we have
huge changes for XGMAC in dwmac-qcom-ethqos.c, that time the
plat_dat->core_type will be set based on the configuration in
stmmac_hw.
This is why I added the check here. If you think this is a concern, I
can remove this check as of now, leave it to the later patch for XGMAC
changes.

Best Regards,
Hongmei Xu

>
> > +             plat_dat->fix_soc_reset =3D qcom_ethqos_dma_reset;
> >
> >       /* Enable TSO on queue0 and enable TBS on rest of the queues */
> >       for (i =3D 1; i < plat_dat->tx_queues_to_use; i++)
> >
> > --
> > 2.34.1
> >
> >

