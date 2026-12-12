Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C826E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 11:20:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Yaj/J0PZ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V1OGtote;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G1e+2VxD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nLCSSNl6OyknEHnSptiqpAoGq7DiuD+ZgeGGI1NIyNA=; b=Yaj/J0PZawVcdb
	G4IdmNkwcGDr3oe1WdbG2onEcuCQcbM2E9QOQoWvMImLfTcTA5oAb+cVtiG/xcwKLWGoWWf982pkH
	1OgaEqZXiP8vEFg7fwCPZMSqYIp1jVoz0PnqkTT09UYE0VgurKHFKpNkxFVjYQbE8/ruhggXJDpT9
	1RGpoOFo+X7BhfYTdPCzjheWsvge9tcWoytXSf9zVUuJHmjYVYhjPn40gQVMmYbO8gwUvEojhZWt2
	DekVswgay8wl9bu058onL/ZrhA98ovuQDRrV19HrGVdpXY310VrawIztbgwRzLLAnOSb9e4omPDdg
	7mNdbARO4PdpLvd/EnDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcL9E-00000002wRk-40BI;
	Sat, 12 Dec 2026 11:20:16 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcL9A-00000002wQw-2gPF
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 11:20:15 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58XGu190616
	for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 11:20:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nLCSSNl6OyknEHnSptiqpAoGq7DiuD+ZgeGGI1NIyNA=; b=V1OGtotekOiL9rvs
	Ck75aNL/DQsoBjfGjF3rUC2R3Tlk1juFMM/Mhl8gVtNjbRMtFq0vs2lY/ARPiN1l
	JYsc0yZdOrPA42+yGk1i9o4v53lnBLX0WHjDLUXW6gkQaWuyKoWZ3FmyNGHfiJp6
	9pUaXYED91aN0pBgyvnGCExrhgyLXZkku3kFVnqTcK8opTrkgH45DMq2Q6eXzk3d
	IbKpa70ZUua+/qACGPrv8fusA0984J7rs5PqKFFHFUu28u9/ZvAqxX6z742E94L8
	a5gLYiK8c3G4YjFE2u3iXbBvAIND6B2gA3tMaURiqevzVqXTYPpFK0Cu7VzcSi5G
	79kedw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrgk50-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 11:20:11 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e2f375c58cso1159426b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 03:20:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797074411; cv=none;
        d=google.com; s=arc-20260327;
        b=SOhdLS6M+spyvBskHy1DKo1kDRXBcuOBl/XpdabcQTNl+yTsIkwcZGQAcLq3GjMFPA
         vyMOmAt5MVjbeADD72d5oI67jznMHQz5bK6xX+5dUr4TNfazn8O3QOzFtcy+a9noY5xF
         U/wDQNptHztl9wOGuRRd2zr7DAXJQqKvNWIcldz8L2p0HED597apepnxRvDCudex3q57
         6XoSz3UrdMInC9815/di8Pu04yR5NsHo+DxJC9xeNWBGEWUgkYbNN72olHZrSHLo3J6k
         7YOackWiKkoKnMkxd5CPKuO1tx6t+ik0te2wFsiOTjLzO6AKUNoCRYesWWB0gV8I9Ix8
         +ZHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nLCSSNl6OyknEHnSptiqpAoGq7DiuD+ZgeGGI1NIyNA=;
        fh=eR1oyeWcr0e7VhymKipdZjKMLZAJ6etvv9TSHFQKwBI=;
        b=qMbXz2yA1HzgwnSIxZmtMTbDyidllEIX0CBizknf091dO8RxTxw4MLxVm9NavcT8VA
         JJf5nTxTsMt1K8HTs4dkLcaDWfaRTy99FCe7oVXMxVYhNX5JyC6zg/7dtaPlOlonEhqQ
         8K+ivtaU4K0EST24KFE8aFSj7VS7eqLb1wntTzTttWJIzAPynSmZignv98Vpu9XKjNld
         7D8TIwaIbkNmGODw3/dd0ekXNrbM1oPOCJPJ3Wd30LGYD5fXkBzTvE8zYbHc3FAqyWTf
         2XbavA6t26F5/PZywNYBCpztoiAzRrWKr8MK21LWFADK6FRRrXmilm/SoWFgnWE5Me1x
         l6LQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797074411; x=1797679211; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nLCSSNl6OyknEHnSptiqpAoGq7DiuD+ZgeGGI1NIyNA=;
        b=G1e+2VxDEQC8V3RaGqP+llSTjyd1a7a/R+uh6l08vE4ltoTpar/077/CsVzEQ2V0FI
         DVwgSYFIYTsT8gxh8Aw6TICrRiY4k++zi5XGMixWDHHP2Q7HpQq4moYktiZS+v0A4Hd9
         SqBR+pkG0jNdqIMaJr4/2QI6V7VOISH8MX5CuLlqIQeAxEweTmdOHVo2+UAXVSx1aNqL
         PLH0BrTvMl5NbPGLn+5cYq7b04zvWJrHHEJxlk1mR1Ov/qPxx59xUWS+Zy5WeP0J3SW2
         p8B4P0Q7nQ3qDX6jlgUncCo0nhAFqa4mGMyqPdnXWXLZW/vFjMtXp2nk3TLaW77gdRJ+
         yysA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797074411; x=1797679211;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nLCSSNl6OyknEHnSptiqpAoGq7DiuD+ZgeGGI1NIyNA=;
        b=tsgeGHLKniMFY0ELWvcoAL9lfVsOZv64qix+ZilvugkdOxvXekyLRegdhGrBhrwGCd
         9EGLkcR7t+9VtX+XiaUlpZ1wclW5D7268cOHcXY6jaVGCJkezgBFfLOhAHQ8RlNaVnf2
         lwSteKuBChwzoxPWmyWVTNk63urJmfppq0DN1d/YL6I2hMyELXNNZNszthPtora6hHko
         r9Q3WKicuWe3/VAVfCm4Flk3xbn13L1+2V8yRQ9jUtYO/gNVYtzv+1TPZKnU0BiPcq3N
         tHwF+FgFTpfsEijpiQaAMlJPSmxxrlZXorkqo3qO2KSRPcb9CWbgIBfUCoWaSCR77hUw
         J4tw==
X-Forwarded-Encrypted: i=1; AL+hErGlMsRGSSMBk94KUrgqPtB23M9Tsfod27ungk1enHFjY5U3bKhFTnQ8AEfFCI09e4EpZjTB/R5+ulPFU3M3nnKQ@lists.infradead.org
X-Gm-Message-State: AB4q+uFq30QM5caQroICyVwOmsb6gvdgPIFCFjvsJWbvOVuEg7Te08ma
	ZQZpMwVk3xdN5MrWniq1bDVP4L/Y7twET/8Y7P/GhXHYnjzCD/UanyGUnqGHnMq7rwm8L1iJZMr
	jJodbV+EVLkvvo681TobpXlaVomCWB0RwAXuMBGGIDqAJDY7Vkri1nVzdAtWIZhT3OBMCuO2i+0
	WmyM/cBGoEevZ5BgukR94QJVZ3sjKj4lYZvdrdjNK9IBHx5kBL2kw1
X-Gm-Gg: AZFdTZfaw8iqU2MZURdAJg3oEUzD1SifKbdgZyIgr1Xp0Tk3yFfp7iMQe6WVi8h5MJ9
	k2FFXWPfQ2Scmk0162UCOUm/TbCmnZ0jdzMRgzQj3W/oKQ5OZOC4k/SU+BbdN6VSNnNl/jBK5qb
	ael3rJuVjVTwodBPvp18NwzbWokvYNxcdCbTC7cWjQqmjOIPF1zkvThe1HIZWbojBIxDg7
X-Received: by 2002:a05:6a00:94c1:b0:8e0:3ea0:803b with SMTP id d2e1a72fcca58-8e97e69e27cmr1268884b3a.0.1797074410352;
        Sat, 12 Dec 2026 03:20:10 -0800 (PST)
X-Received: by 2002:a05:6a00:94c1:b0:8e0:3ea0:803b with SMTP id
 d2e1a72fcca58-8e97e69e27cmr1268847b3a.0.1797074409742; Sat, 12 Dec 2026
 03:20:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211215751.510915-2-ivitro@gmail.com>
In-Reply-To: <20261211215751.510915-2-ivitro@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 12:19:55 +0100
X-Gm-Features: Aa3M54qxcv6ILIVKowXFLkbLSxFY_mwe_CF7mjmC2rSk5RpqX5jm0UZ2ydrVUeY
Message-ID: <CAPx+jO_NES6uYiH=Y83fHbBBXyHqd1XEkokQMO0WNiQT9YkWMg@mail.gmail.com>
Subject: Re: [PATCH v3] pmdomain: imx8m-blk-ctrl: fix suspend/resume order
To: Vitor Soares <ivitro@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Vitor Soares <vitor.soares@toradex.com>, linux-pm@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        Marek Vasut <marex@nabladev.com>, Adam Ford <aford173@gmail.com>,
        Dario Binacchi <dario.binacchi@amarulasolutions.com>,
        stable@vger.kernel.org, Advait Dhamorikar <advaitd@mechasystems.com>,
        Lucas Stach <l.stach@pengutronix.de>,
        Francesco Dolcini <francesco.dolcini@toradex.com>,
        Peng Fan <peng.fan@nxp.com>,
        Alexander Stein <alexander.stein@ew.tq-group.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA0NCBTYWx0ZWRfX7RFZ6g4AWweO
 6j31JQkylEXKCWAvRFDYSczSKD8P2re8g0lg0c1HESBthfOXLhm2XGMEDaeVEX2khW8Po1n/a+h
 idP5CdxH2iCoipb7UcU6UVoS1pvSPCfHwC/itJYgwNCbDxjvXzAO7WazG6Y85Z4Y0O+2Ql/NtrK
 csHjte44uRWw73dpQaYRHEJd3alkDoTmig6H8fZOzn6WS4WwWGrNeaXUhs4m1IAjbjdQcjMMMYF
 4Us1ZIhxvX3WlDhX9f7b14BvfhmeGMTLOgeYt130wsgfd9EtxKEIDhkImB5DLN9X0l1aSauM97y
 hE1SRVVdeSPCKyycvlCQypkmqvQKX/dx5jVe0npeKnFmaBBUErnLiwmzaXBbuvrfOKBiM4Xlhzo
 hdxOyX19+gv+kM4fFEi5buWM7XktnSmZSRsQihUsHe3/RqQp5I5jdH1ceedtgwr/Q425OTFk8dJ
 M/CqvU/ERYbP+0i4a1w==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1d2deb cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=m8ToADvmAAAA:8
 a=1sDxc9piAAAA:8 a=8AirrxEcAAAA:8 a=8f9FM25-AAAA:8 a=cHuTVevf-bZDx-Y_8jAA:9
 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22 a=kCrBFHLFDAq2jDEeoMj9:22
 a=SbZ2-jNbB10f3ECG57Fo:22 a=ST-jHhOKWsTCqRlWije3:22 a=uSNRK0Bqq4PXrUp6LDpb:22
X-Proofpoint-GUID: V2qLJ6Cb-o6bpGcMCSqIkcAPt3VsAJtT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA0NCBTYWx0ZWRfX3GODG7tn98RR
 k8/R1/8ONsseVCJOEpfzSWGUBVdOIftreoh44Ts3vY0p4Rw9Ll9L1n/jPCEHMFx6+7vkxkpkW/q
 yBFO3nMdQZs1CWAkXkbbq3KptsnH9Ns=
X-Proofpoint-ORIG-GUID: V2qLJ6Cb-o6bpGcMCSqIkcAPt3VsAJtT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120044
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_032013_243196_97D6C5D5 
X-CRM114-Status: GOOD (  36.03  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 10:58=E2=80=AFPM Vitor Soares <ivitro@gmail.com> wr=
ote:
>
> From: Vitor Soares <vitor.soares@toradex.com>
>
> The GPC domains behind a blk-ctrl are driven with runtime PM on the
> virtual devices from dev_pm_domain_attach_by_name(). Runtime PM is
> disabled in the noirq phase, this is why the ->suspend callback exists:
> it keeps the virtual devices runtime active, so the runtime PM calls in
> imx8m_blk_ctrl_power_on() and imx8m_blk_ctrl_power_off() do not fail in
> the noirq phase, while the genpd core powers the GPC domains off and on
> through the virtual devices. This requires the virtual devices to resume
> before the consumers of the blk-ctrl domains: genpd_resume_noirq() of a
> consumer calls imx8m_blk_ctrl_power_on(), which accesses the blk-ctrl
> registers expecting the bus domain to be on.
>
> Nothing orders the virtual devices in dpm_list: they have no parent and
> no device link to the blk-ctrl or its consumers. On i.MX8MM the VPU
> codecs resume before the virtual devices and the CPU hangs in
> genpd_resume_noirq() of 38310000.video-codec. The system never resumes
> from suspend to mem; with a watchdog running, the board is eventually
> reset. The same happens on i.MX8MP with the media blk-ctrl, where the
> CPU hangs in genpd_resume_noirq() of the MIPI CSI-2 receiver, and with
> the VPU blk-ctrl when the hantro-vpu module is loaded after the blk-ctrl
> has probed.
>
> Add a stateless device link from the blk-ctrl to each virtual device,
> bus domain included, so they are suspended after and resumed before the
> blk-ctrl and its consumers.
>
> Fixes: 2684ac05a8c4 ("soc: imx: add i.MX8M blk-ctrl driver")
> Cc: stable@vger.kernel.org
> Reported-by: Advait Dhamorikar <advaitd@mechasystems.com>
> Closes: https://lore.kernel.org/all/CAAPs2HTo=3D4+AEw1+vcU6c9vt_O2BfF+gv3=
FFvx9G3KLLzCOsHw@mail.gmail.com/
> Closes: https://lore.kernel.org/all/fccbb040330a706a4f7b34875db1d896a0bf8=
1c8.camel@gmail.com/
> Suggested-by: Lucas Stach <l.stach@pengutronix.de>
> Co-developed-by: Francesco Dolcini <francesco.dolcini@toradex.com>
> Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
> Reviewed-by: Peng Fan <peng.fan@nxp.com>
> Tested-by: Advait Dhamorikar <advaitd@mechasystems.com>
> Tested-by: Alexander Stein <alexander.stein@ew.tq-group.com> # TQMa8MPxL/=
MBa8MPxL
> Signed-off-by: Vitor Soares <vitor.soares@toradex.com>

Applied for next, thanks!

Kind regards
Uffe


> ---
> Changes in v3:
> - Rebase on ulfh/linux-pm next, on top of the boot-on series from Dario
> - Patch 2/2 of v2 was applied for fixes; this is the remaining patch
> - Collect Reviewed-by and Tested-by tags
>
> Changes in v2:
> - Link the bus domain virtual device too (Francesco)
> - Add the per-domain links right after attaching, before pm_genpd_init(),
>   so the error paths stay symmetric (Francesco)
> - Rewrite the commit message: v1 described the ordering as a
>   parent/child effect, but the virtual devices have no parent; their
>   dpm_list position relative to the consumers depends on probe order
> - Explain why the ->suspend callback is needed, as asked by Ulf on v1
> - Add the i.MX8MP media blk-ctrl report from Advait
> - Drop Lucas' Reviewed-by, the diff changed
> - Update the ->suspend comment, the order now comes from the device
>   links
> - Rebase on ulfh/linux-pm fixes
>
> v2: https://lore.kernel.org/all/20261126164058.2373605-5-ivitro@gmail.com=
/
> v1: https://lore.kernel.org/all/20240418155151.355133-1-ivitro@gmail.com/
> ---
>  drivers/pmdomain/imx/imx8m-blk-ctrl.c | 31 ++++++++++++++++++++++++---
>  1 file changed, 28 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/pmdomain/imx/imx8m-blk-ctrl.c b/drivers/pmdomain/imx=
/imx8m-blk-ctrl.c
> index 680a76b49ac4..0b70797e758a 100644
> --- a/drivers/pmdomain/imx/imx8m-blk-ctrl.c
> +++ b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
> @@ -341,11 +341,21 @@ static int imx8m_blk_ctrl_probe(struct platform_dev=
ice *pdev)
>                                              "failed to attach power doma=
in \"bus\"\n");
>         }
>
> +       /*
> +        * Make the genpd virtual devices suppliers of the blk-ctrl so th=
at
> +        * they are suspended after and resumed before the blk-ctrl and a=
ll
> +        * its consumers.
> +        */
> +       if (!device_link_add(dev, bc->bus_power_dev, DL_FLAG_STATELESS)) =
{
> +               ret =3D dev_err_probe(dev, -EINVAL, "failed to link to \"=
bus\"\n");
> +               goto cleanup_bus;
> +       }
> +
>         bc->power_nb.notifier_call =3D bc_data->power_notifier_fn;
>         ret =3D dev_pm_genpd_add_notifier(bc->bus_power_dev, &bc->power_n=
b);
>         if (ret) {
>                 dev_err_probe(dev, ret, "failed to add power notifier\n")=
;
> -               goto cleanup_bus;
> +               goto cleanup_bus_link;
>         }
>
>         if (bc_data->boot_state_readable) {
> @@ -406,6 +416,15 @@ static int imx8m_blk_ctrl_probe(struct platform_devi=
ce *pdev)
>                         goto cleanup_pds;
>                 }
>
> +               if (!device_link_add(dev, domain->power_dev, DL_FLAG_STAT=
ELESS)) {
> +                       ret =3D -EINVAL;
> +                       dev_err_probe(dev, ret,
> +                                     "failed to link to \"%s\"\n",
> +                                     data->gpc_name);
> +                       dev_pm_domain_detach(domain->power_dev, true);
> +                       goto cleanup_pds;
> +               }
> +
>                 domain->genpd.name =3D data->name;
>                 domain->genpd.power_on =3D imx8m_blk_ctrl_power_on;
>                 domain->genpd.power_off =3D imx8m_blk_ctrl_power_off;
> @@ -417,6 +436,7 @@ static int imx8m_blk_ctrl_probe(struct platform_devic=
e *pdev)
>                         dev_err_probe(dev, ret,
>                                       "failed to init power domain \"%s\"=
\n",
>                                       data->gpc_name);
> +                       device_link_remove(dev, domain->power_dev);
>                         dev_pm_domain_detach(domain->power_dev, true);
>                         goto cleanup_pds;
>                 }
> @@ -473,6 +493,7 @@ static int imx8m_blk_ctrl_probe(struct platform_devic=
e *pdev)
>         for (i--; i >=3D 0; i--) {
>                 pm_genpd_remove(&bc->domains[i].genpd);
>                 imx8m_blk_ctrl_put_boot_on(&bc->domains[i]);
> +               device_link_remove(dev, bc->domains[i].power_dev);
>                 dev_pm_domain_detach(bc->domains[i].power_dev, true);
>         }
>
> @@ -481,6 +502,8 @@ static int imx8m_blk_ctrl_probe(struct platform_devic=
e *pdev)
>
>  cleanup_notifier:
>         dev_pm_genpd_remove_notifier(bc->bus_power_dev);
> +cleanup_bus_link:
> +       device_link_remove(dev, bc->bus_power_dev);
>  cleanup_bus:
>         dev_pm_domain_detach(bc->bus_power_dev, true);
>
> @@ -499,11 +522,13 @@ static void imx8m_blk_ctrl_remove(struct platform_d=
evice *pdev)
>
>                 pm_genpd_remove(&domain->genpd);
>                 imx8m_blk_ctrl_put_boot_on(domain);
> +               device_link_remove(&pdev->dev, domain->power_dev);
>                 dev_pm_domain_detach(domain->power_dev, true);
>         }
>
>         dev_pm_genpd_remove_notifier(bc->bus_power_dev);
>
> +       device_link_remove(&pdev->dev, bc->bus_power_dev);
>         dev_pm_domain_detach(bc->bus_power_dev, true);
>  }
>
> @@ -518,8 +543,8 @@ static int imx8m_blk_ctrl_suspend(struct device *dev)
>          * can power down our domains and more importantly power them up =
again
>          * after resume, without tripping over our usage of runtime PM to
>          * control the upstream GPC domains. Things happen in the right o=
rder
> -        * in the system suspend/resume paths due to the device parent/ch=
ild
> -        * hierarchy.
> +        * in the system suspend/resume paths due to the device links to =
the
> +        * genpd virtual devices added in probe.
>          */
>         ret =3D pm_runtime_resume_and_get(bc->bus_power_dev);
>         if (ret < 0)
>
> base-commit: 054c7e3b45d84e3f710471756775a3fe0740cd17
> --
> 2.53.0
>

