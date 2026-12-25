Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 644D6606A681
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 08:15:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mRW0ek6G;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QUrdAD97;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i7Zvb5oV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qYFbES5XC568WoLNo0H9dFm4sXgVvNA1ljw7eCvVN60=; b=mRW0ek6GbN0rLD
	NrB68O14XGIWTh4wVDXcURFPv2YrlxkD79uXgmiAQd/N0xoOhbLXWbAxanbHc0BA11KeRyUq+U/PS
	Qi8hpQ4MWHMZLA/f09dPb0nzk/TySclv4OrF+yqLNH/IKYC9H6Td7jgU3nly6jRFJdlUi7mP54IDw
	mGLOuwwNL8mrwOCe0xOYRPXd7gefBjAZgpFt6yTexp+1iFwxI5hGwevcwaSRaMtBqOruJXMtb5BTl
	kPdtszMcfa5c6BBb/ngPrTOyOzh8F2SaVFYm2sE1PXH+mQxYITptYRRhA6vn48e86OHFpHEAtUYhs
	oQY7OmSmWGCPysB31XYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh0SC-0000000G70n-3RTJ;
	Fri, 25 Dec 2026 08:15:08 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh0SA-0000000G70N-0hma
	for linux-arm-kernel@lists.infradead.org;
	Fri, 25 Dec 2026 08:15:07 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP867dR936640
	for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 08:15:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qYFbES5XC568WoLNo0H9dFm4sXgVvNA1ljw7eCvVN60=; b=QUrdAD97pni5DNQg
	MiHnp7pk4jaRl9nxfsXVP1q7aS7rN2f0gA7qOLRG2IbXk1I7ET/KDT414O8HCYCL
	/vS+vJXpu1MtROIgMDfVHyE/JtlbFnH0301fuzdW/YzJ84cBTM5rH3tNfd4Mo2ex
	a62XtfqRxO3ljSvAScCf/76P2CnnJocBtgMwZ5ZAc1yA6txV5JPsz3vmo3Utf+3G
	D1iUi/eIp8xd7rJvyzHSCI4v7LzmnxDR2U5h4bxxXK8z6XzwSFrE5PZnDiXLdB0W
	zMtji9jYCFyhbxqhiYB9j8zH8f57WbrCobVZOuYXiya0WhU5YGtaKhtHYQkypC1p
	b/dMVA==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js1ndju5u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 08:15:03 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b74d3a1521so51912827b3.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 00:15:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798186503; cv=none;
        d=google.com; s=arc-20260327;
        b=MLbNznvtEHUTzCt75ffwhJRC+qWt6ek/eXs3iinazb//F3xXxONHlk8ORZ8IM1nAwW
         L0ERF2Dhbi7BB+pERZfzkIDlQp26PdLXeGqmtJuE6ttQvDT0jZTFDlPgnwKMFyvUHZ0u
         UITEKRVmym3nZCmfKe+fvoCV7m0jU0twW5cWwkaPtdUgDuJ4r6M5aE0xUef+nCYRqYUw
         KQbqt1M4ltRIj6YIDFlETvjLABhtQv1rH9Xq0c0aWvRnEfeSOBCrr/w59MGi8nGrgkEA
         kirhoAfQ8lNfuOBXH/hAUVpsiwv5QIw8E7S859rcE7+hH7JuA6OCQhK7mjYmp9+MIZgM
         zbow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qYFbES5XC568WoLNo0H9dFm4sXgVvNA1ljw7eCvVN60=;
        fh=RUd3gs16ZW5OBT94Mym0chsT+RGbcB6ggsHWqW+jxW4=;
        b=jP50ZfzVOxAtm7dMhI6RcERLAb8vL4Hf9tvGu197mJnMSI+Y4nlBGDkLOgr4IFXUqG
         wJCebk35VClN/5ohX+Xpv9sqZ/HHCOWGVYhmqu8dVxR1DfdDFG4BPRnCf9rMD4vPo3Kg
         Ikhff7st6Q5cb5fG/CBfx66NFv3CbYtxJhx2htfyeOFAgdEvXozT46yoVGdZHXM6yuGl
         e8dZgto7yK1dn0x0aAeHTzPMxSlWNfZ9DwLwjxvZuOTpo4U02BwYfy1mLg64CelMBBdU
         xcXcN3NctzOgtpigjgWv+BKGt/4ZQfllFms4SRB/gpmbuSbZwA97oEzeB3dRG/gZBkrs
         mqfg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798186503; x=1798791303; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qYFbES5XC568WoLNo0H9dFm4sXgVvNA1ljw7eCvVN60=;
        b=i7Zvb5oVgAb2HGEaeb+jrm8r6sJE2Y+Nhslgoex5QQQLdO4MALSqQWfHMzkwMz025z
         FQTTaX8/akvv/xwWPkfo70V2nhENvaOweTayWtPVSifH2bAxnZnzkT97bf6sjXF3UQV6
         j7G0CjNyyRQWDD9X4ZARo3ZOgAS7pyM7K9dsj/v7SscuLWh6tEEtgfdZd69kRw/xj4SP
         kPdcEArIekZZvCu0oFNVazJuE47IGBnl4ubPFHh9WzxJP43HHLtKEU7aL/sSaKxMWe8F
         4bffxU3mCflHGQAsT2eTFlG/MOa3/R5IjAbld5pVJnMVq2hcBJ7WuRv7+PVAUt7TryWk
         S3WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798186503; x=1798791303;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qYFbES5XC568WoLNo0H9dFm4sXgVvNA1ljw7eCvVN60=;
        b=INaRVwCMzStdcHFoqMeI6kqUF3Fh13Ti61i6aYQDfWsTwCTtEQx8LaeUvD2iqxVv+R
         nzRb97FOPn+rvUYf2rTtIjssS2qM/Ys3P+4NLKTt5nhE1qzmk6mRa6mF7iLbxFI6MjX1
         Xf4PXae8ytxnx+PGb8irkf2lSYosrwGM46JpH3o5F6E0tlhrVhqyqeC1K50EEH+Cyowg
         05Lm9C/uvPBfcuA08VK3YOSqNUnnUX3E0KboxwKd+mL6QyYLYNfPAIMyX3px+i85swGn
         9NS0YBq73ynlAOJ89I4TMyoXpxXHXDJTDXCHxaSPoE/V++h3HhKkvjodKgWWR203AVcv
         2+bw==
X-Forwarded-Encrypted: i=1; AL+hErGrJPpYbltTKm42JWI06AOJbE5nm8yU0//YgEK448WVfXp/A0TpH5Hji9Sj6YDTMgJfSqN/pzit9U9BA5REmyoI@lists.infradead.org
X-Gm-Message-State: AB4q+uG3BzVi1AoaAuXpCF4SSKzYcDxDfl9kjdgsB6Y1trji00Yp6Q6m
	si6kmkLJaMxjhSbiY5W9xRRGzNATJi4/lPg38otubOaKBphUa6LTXdZXNgZyzprwWI8tdPnPNmR
	2xRXgu0ZzBTDFo5ASkm1TrgjgijcVl3KHIzxYY9hqVeToDw+Ch5KN5qWGfAyoi1oRap3Iqei9MD
	Dac3rr466tBWkSeVoPd4hTW0jFQLNc3rcvdj7G7py77Rjorp5fVDhF
X-Gm-Gg: AZFdTZd+8blhjN/ZKVMBjMvT6D1KLEv9Ptm7uSGzxaPQQwh3qsETsC8uCmBHn6Eu7z/
	xFn94w9pReHNX9QD01HpAViTeX/g4istksjkBOMwOF4pb6f9/iU9ja13yNI903p1qZrkTICPSnZ
	6APUaPric6r1Hvg5FCWLnBmLNXG9N+1SIWf+Vo9mJhKO60fY2dCgirKid3S2pkrS0jSJa6
X-Received: by 2002:a05:690c:6605:b0:8b0:f0cb:80d9 with SMTP id 00721157ae682-8b91931f10emr33956267b3.29.1798186502304;
        Fri, 25 Dec 2026 00:15:02 -0800 (PST)
X-Received: by 2002:a05:690c:6605:b0:8b0:f0cb:80d9 with SMTP id
 00721157ae682-8b91931f10emr33955987b3.29.1798186501823; Fri, 25 Dec 2026
 00:15:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218-stmmac-safety-fixes-v7-1-389c805d33e1@oss.qualcomm.com> <179803881974.179043.3418396988199386561@kernel.org>
In-Reply-To: <179803881974.179043.3418396988199386561@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 16:14:50 +0800
X-Gm-Features: Aa3M54oga-IFQ5uef-Z-Rpg64J4RKkfoYAupNmUV7hecpnlELQzb8m0_nFiswLU
Message-ID: <CAPTcHHTyMK84OGaetPKjZepuqc4KiMu_1AaNTXk=0u4iKRW79Q@mail.gmail.com>
Subject: Re: [PATCH v7 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
To: netdev-bot+sashiko@kernel.org
Cc: mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch,
        davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
        pabeni@redhat.com, mcoquelin.stm32@gmail.com,
        alexandre.torgue@foss.st.com, brgl@kernel.org, bigeasy@linutronix.de,
        clrkwllms@kernel.org, rostedt@goodmis.org, linux@armlinux.org.uk,
        ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
        john.fastabend@gmail.com, sdf@fomichev.me, fancer.lancer@gmail.com,
        andrew@lunn.ch, netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAzMiBTYWx0ZWRfXygHOIrKM2m5f
 gauj4Hd9BuOE9rUgNgLEbILfqgg3aeFZdyCkwa/p9fBJx6IhwXerAEL4SuwLWgpL6XwpJ+Pke9R
 91IAwUVxroKiOGwuLCe/me/qH0uXjuI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAzMiBTYWx0ZWRfX7H1TcSbu6GRI
 3sYKX8sOYiH9709YNQmQb/4S5dKm7jn4SQTLf8P78JBLhf7YR/A126+C0hZGXn9cHnISLC8bJaD
 GrkI6ZLHv6UrgYzL2VfSGytLsGyH0pgfYkbKk437EaLGyVpHQE+0wY1L3UzClRfOdMDbQivaR5p
 gFGYNl8bGCbA/e0O55KbXCvTNbxv1RCuHb590ERrA1M/8fFki6Vnz590J86NerzMfJqrDFYaSm5
 4taz2FAREYhLWCXDfXxptiHqZJxPFw95sMhl7sCljV/omUnWXYibOncsncbkWsWAFMf/6tSvCES
 LkAOra6aQpP8qdcDPu6Z+AwEs5q8aQh6mpcAKK8g0EMdtAoNqExdrShx4vqHzc/A3GAsGHWYni4
 kFrDOdoQM7ggLLRpXJOyQ3FbOM1sTvP3bRZdtdpt3tdkcinHo97vQfYMBmcAS1jri7vd+ZBc3Zc
 GCWkx4lE2sVxbxfcMPw==
X-Proofpoint-GUID: 0c4Cj22bI1OyOuYJnUjdSBoPrFEq_F2O
X-Authority-Analysis: v=2.4 cv=ePqGH3p1 c=1 sm=1 tr=0 ts=6b2e2607 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8 a=0wrxjEsnTtJ4lXzq7f4A:9
 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-ORIG-GUID: 0c4Cj22bI1OyOuYJnUjdSBoPrFEq_F2O
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250032
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_001506_250108_58C1A87C 
X-CRM114-Status: GOOD (  37.79  )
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 11:13=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wr=
ote:
>
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>
> Low priority / nit picks for your consideration:
>
> - [Low] The commit message does not explain the real precondition for the
>   failure, and part of its wording is wrong.
> - [Low] The comment added above qcom_ethqos_dma_pre_reset() (dwmac-qcom-
>   ethqos.c:635-639) says that "QCOM GMAC4 DMA soft reset requires an=E2=
=80=A6
>
> --
>
> net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error
>
> This adds a pre_reset hook to plat_stmmacenet_data. stmmac_reset() calls
> it before the DMA soft reset. The Qualcomm ETHQOS glue uses the hook to
> enable SGMII TX-to-RX loopback and the functional clock, so the DMA reset
> no longer times out after safety error recovery does
> dev_close()/dev_open().
>
> > After a functional safety error (TXUES), stmmac_reset_subtask() perform=
s
> > dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts do=
wn
> > the SerDes. When dev_open() calls stmmac_reset() shortly after
> > serdes_powerup(), the external PHY has not yet recovered its CDR lock,
> > so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.
> >
> > Add a new pre_reset hook to plat_stmmacenet_data, and assign callback
> > in Qualcomm ETHQOS glue driver implementing pre-reset setup (SGMII loop=
back
> > and function clock enable), and performing the pre-reset check in
> > stmmac_reset() before the actual DMA reset in stmmac core.
>
> [Severity: Low]
> Does this description leave out the real precondition for the timeout?
>
> ethqos_mac_finish_serdes() turns the loopback off on every phylink major
> config:
>
> ethqos_mac_finish_serdes() {
>     ...
>         qcom_ethqos_set_sgmii_loopback(ethqos, false);
>     ...
> }
>
> Before this patch, the only runtime path that turned it back on was
> ethqos_clks_config(true). That function is only reached through
> stmmac_runtime_resume()->stmmac_bus_clks_config().
>
> stmmac_release() drops its reference with the asynchronous
> pm_runtime_put(). stmmac_reset_subtask() then calls dev_open() right afte=
r
> dev_close():
>
>         dev_close(priv->dev);
>         dev_open(priv->dev, NULL);
>
> The device usually never runtime suspends in between, so no resume runs.
> This path then runs with the loopback still off from the last mac_finish:
>
> stmmac_open()->__stmmac_open()->stmmac_hw_setup()->
>     stmmac_init_dma_engine()->stmmac_reset()
>
> Could the commit message mention this runtime PM dependence? It could
> also say what was incomplete in the Fixes: target 3c466d6537b9, rather
> than only the PHY CDR lock.
>
> The subject and body also tie the problem to TXUES safety errors. The hoo=
k
> is called from the generic stmmac_reset(), though, so it runs on every DM=
A
> reset. That includes any quick close/open, stmmac_resume(), and possibly
> stmmac_change_mtu() via __stmmac_release()/__stmmac_open(). Should the
> description reflect this wider scope?
>
> The phrase "performing the pre-reset check in stmmac_reset()" also seems
> off. plat->pre_reset() only writes registers and doesn't check anything.
>
> Finally, the hook is installed for RGMII-only compatibles too, where it
> only sets RGMII_CONFIG_FUNC_CLK_EN again. That looks harmless, since the
> bit is already set after the POR writes and nothing clears it. Could the
> commit message say so?
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/=
drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > index d24509a4b4d7f..6596b5b9d74ca 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > @@ -632,6 +632,20 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_p=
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
>
> [Severity: Low]
> This isn't a bug, but this comment reads as if all QCOM GMAC4 hardware
> needs the loopback.
>
> qcom_ethqos_probe() installs qcom_ethqos_dma_pre_reset() for every
> compatible. However, qcom_ethqos_set_sgmii_loopback() returns early unles=
s
> needs_sgmii_loopback is set:
>
>         if (!ethqos->data->needs_sgmii_loopback ||
>             (ethqos->phy_mode !=3D PHY_INTERFACE_MODE_2500BASEX &&
>              ethqos->phy_mode !=3D PHY_INTERFACE_MODE_SGMII))
>                 return;
>
> Only emac_v4_0_0_data (sa8775p) and emac_v4_0_0_scmi_data (sa8255p) set
> that flag. On other GMAC4 variants such as emac_v3_0_0_data (sc8280xp),
> the hook only sets RGMII_CONFIG_FUNC_CLK_EN.
>
> Commit 3c466d6537b9 limited the loopback to sa8775p-ride-r3 on purpose,
> because its AQR115C PHY gives no RX clock at reset time. Could the commen=
t
> say that only platforms with needs_sgmii_loopback need the loopback?
>
> > +static void qcom_ethqos_dma_pre_reset(struct stmmac_priv *priv)
> > +{
> > +     struct plat_stmmacenet_data *plat =3D priv->plat;
> > +     struct qcom_ethqos *ethqos =3D plat->bsp_priv;
> > +
> > +     qcom_ethqos_set_sgmii_loopback(ethqos, true);
> > +     ethqos_set_func_clk_en(ethqos);
> > +}
>
> [ ... ]
>
Will refine commit message accordingly

pw-bot: cr

Best Regards,
Hongmei Xu

