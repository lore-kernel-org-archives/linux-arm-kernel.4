Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07879606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 10:55:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3xo0iP5o;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N0m1g8F5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bxere2YX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RiBHLq1dAkUXoeM6NGUO8OlW8sstwZuFwbKbULixLbg=; b=3xo0iP5ocbJ7hf
	MbqquTg5orzMSnPih/bH0WYo0Lq4+9REmsIxMx9NJM3x/3LEHEZrVohb/c+dM/Vu6WFvEC0LIXaU8
	qnYnMpjRVvUzUVYjvscFaO7zaXsOWDNEq73fKB+IIucTIw3YAUsW60yZBofNJ3/i90JM3b4TOqZb3
	t5WbgTqZNl8D/106PyQUFe2GC59EZOSmVibnxpg4gfrt1oUGF2tSWJo7PhGBt6gBwPLGupjw/TSz2
	G9UJLFVxGWNBrEHZtWCov6OWhmm4G27FQTi2yAtpnoj6QETlct0PTpB1d8OawFmGSOM/GXaRrv0Bv
	wAePTRt0LN/i7TptR0fQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyHo-00000000V9F-0gvE;
	Fri, 11 Dec 2026 10:55:36 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyHl-00000000V8A-2ZVK
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 10:55:35 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pqW0904771
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 10:55:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RiBHLq1dAkUXoeM6NGUO8OlW8sstwZuFwbKbULixLbg=; b=N0m1g8F5phBc6nMp
	ajOP1/Gu+TB2FJOhPMBeerDMvr77s2tkkGJOYWLgZFqUN+393FewQElt9/TMgOp4
	NY8V4n64tOuKTAG4ckYV6lSk820Jh2pHdypc98Db4QZSP/w7+9gx5Fs9jQQoemts
	rJVtRTerVMgJqJlOAa20LVusqdZlVItv7sECDKREVvbgMkaRJED6tLJ42f1M2Hse
	KGaXg6FuWf45I2W5Wyx2fm7ejIm45K+LqGlXPI48x5tC8b1DOKwsbUS8jVaWoaMm
	wzps/NwNg/5Pco/0knnJY7EP/X3/FrIVpDEpfYTLgR3+d6nN+TEXEChUXQ7ODmwG
	duGAIA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpa3rd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 10:55:32 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f398eed127so11108825ad.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 02:55:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796986531; cv=none;
        d=google.com; s=arc-20260327;
        b=swvqWi2y7ZfP1d6wqkmjdtLVx4ocEsPVWwUDTx1vhURQjC4FF0K3kY+iD8Akz+r0Pu
         YAseLTWdl5rxdXkVb9fGh/Op4Gqetg/Sp9X/SQLTZZSeojT/1KYNXNDUPkS9U2WCVdjb
         o9WVaOOAvdZUnAS7plKI8xwt9HOHgzCzEifBrKjNrVTnX0C25Pa5VDevUamwI5ujkS0x
         pEJ41abJ75r0tDYkao/OKyXBAvHb4Ak2Y6frBy5lXEXyyLxhMyA4Nlb4Z7Fi39XsRSYa
         YSsgb9ZzBt5b4FDKaR28t5lCLTevyiRYBs/uQ3+l3Vwj5015qAV8xrdbXv6rTz75V+Av
         ZM2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RiBHLq1dAkUXoeM6NGUO8OlW8sstwZuFwbKbULixLbg=;
        fh=1gciiBNqSOGu9gGoRWjp9DOeyAcl8ZzY47tzyQ6BA8c=;
        b=pEHVFckQfPS59gw2TCvmmgeXKYq/em0INTYaglhk3tAEtsJrDbg/noPhwLablLJNNX
         kUGDTjuAnjdSPm63qGthgAbcBNV5oUqJbSvUm9uDd2p7n9bePnGf4ZxNz84fVGjbeUdr
         lWFrvagzgm29uSbrjr2SHya/Rcozt9CsPOKN4EeZrAxwABr4psfYSO/9WrtpLBfYT0Ku
         Q/7/PbkR4OnX22H1X0XLrpYtBpAak2hPSJjuS4PfY0FhpA8q2GNyrnkXI8olnfBSH8rk
         +qnk1M9eowbzDaTNP7RjO1VUTlfBmsK76OkQkjijfrxP82z00Jp6Vgq0KuNI0pYVVgEG
         D9BQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986531; x=1797591331; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RiBHLq1dAkUXoeM6NGUO8OlW8sstwZuFwbKbULixLbg=;
        b=bxere2YXzPVSOb8U42+tTrWXfRthwIaQ/EgukZBuL5znKek5wk3mqGeog/VCc7NPSk
         eabXj8k/qbQWw1k6JNQUzcI7wHeWG4EwsqeUkmMBdYmxWWnGE54ioLlcHiI6R9PskpEg
         n4JSy9Ayb9EPD6MkQwYZI8cTXbDgwkfnNwL13L0qaUh8HVrKC/VJ5SVtOZcsB0DMTFi9
         tzXFWL8s5XRWASrfeFgVUJUUz9O94J4iq1+VqC5popOoslXL/v8VABLj8aOqLGZHfLEU
         kDaPcqrCxuj3b1HPhFDuOuEtbIOhZW72wsxtJwprnBSDCx2UnpoOFxMTAr9KCeLCkhMy
         miRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986531; x=1797591331;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RiBHLq1dAkUXoeM6NGUO8OlW8sstwZuFwbKbULixLbg=;
        b=OUNPBNGgavAATJg29BqkTBvSZ5ZH21Pu6ePI3AlUIjbx6z8ZyygBFE4Gn02c55+8Pz
         dQiVaOQb4qIJjMnM2ITEhPgWNWyhAMcOVwT1Bv4tycLGQaKcDhm91IFHI4dUS67V5XsG
         e6sLHuK+3knXQDbzQSk2JL6qwlQpFCO/w8kuVoOqM9GM5n3lZkmtk3Wd/RmA1rSRjcgo
         xPuo0e0au6wqcDHkh/RO9meT7CL0NTLF/QcgQ0IyUinqBcqFIKiz2NvhMc7plgCu8itP
         808Nn8kyPQ5CYjUYBC1dPrOdp3bbus3oszZFpTmseULDqfPhIa3/3YiYNJ8rUY81un3n
         k0Bw==
X-Forwarded-Encrypted: i=1; AL+hErH7A5/t2ozL6Y8m49EJNMXue3uQ1f33ijPlClnt260DFFvQRYkqCtrcp/Tdcsq4W+ggdYP5/tzuCQ8WaQ5sjaRk@lists.infradead.org
X-Gm-Message-State: AB4q+uETNJJrFPeFfw/VRUXACx0reLOheQ4o2Xj7j5fBO9zShD76fTYL
	hPaxuGHM7duCOgx0wjWbKX+G/B6nf6yGTLOXSaAW2KLNb4nRDT7CS1LhCPj/o/LRxyBd4MnjT7k
	OR9d48TZioz+0in0irxr0Hodg7bbgXpml9bZ8TGGsFnI9XIscBJ5s1B62UXBF1j8d7GAXNBoBVg
	t9uG9LLVuxyzfwm23d5RAf8htSS2HhuSoNsPRiTLhYPL6AFYsI2t6c
X-Gm-Gg: AZFdTZcjVp4JlzMhYR+pGYXQ57N0ieAGgdfeP7Mq1AzNYz6ICVIicEG0mKkbv5cX4Vm
	Z1KMHrYjjL776ZZq65BpoO6rI7YtBTsF2m8AtnaYHZgSwwyGGlyXZZM9YCZzdOC6wsbErdUQeho
	g+LZi2igNxORtIFSsAj4WE4HoYHoi6N72aqKfOcueg6JORq06YUHXPvsfhSiySJkmSXqhW
X-Received: by 2002:a17:902:d4c3:b0:2f0:9d08:7add with SMTP id d9443c01a7336-2f47bb1e15bmr25088675ad.58.1796986531165;
        Fri, 11 Dec 2026 02:55:31 -0800 (PST)
X-Received: by 2002:a17:902:d4c3:b0:2f0:9d08:7add with SMTP id
 d9443c01a7336-2f47bb1e15bmr25088395ad.58.1796986530657; Fri, 11 Dec 2026
 02:55:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125000349.3385325-1-briannorris@chromium.org>
 <20261124160343.v2.3.I42273470eab028b2ae2e128d338783b5bdcb4e55@changeid>
 <CAPx+jO_Pjjqu3usy1XczyvMOH-Q+tgkZZF5xfTBpxFDJsAAgiA@mail.gmail.com> <axsFEJe0WMpfkRtH@google.com>
In-Reply-To: <axsFEJe0WMpfkRtH@google.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:55:19 +0100
X-Gm-Features: Aa3M54oLVNcUKyEZcbqrCIF-gI-kDrw8SdVkZltS2RlPe6WwkpsVnE2aMb_BOh8
Message-ID: <CAPx+jO_n4JfHynP982fyUNq32m=HFnzo-6biweDZtCnkPWqc8w@mail.gmail.com>
Subject: Re: [PATCH v2 3/9] pmdomain: google: Add CPM power-domain driver
To: Brian Norris <briannorris@chromium.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thomas Gleixner <tglx@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Peter Griffin <peter.griffin@linaro.org>,
        Tudor Ambarus <tudor.ambarus@linaro.org>,
        =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Radu Rendec <radu@rendec.net>,
        =?UTF-8?Q?Jakub_G=C5=82owacki?= <jglow@google.com>,
        linux-clk@vger.kernel.org, Douglas Anderson <dianders@chromium.org>,
        devicetree@vger.kernel.org, linux-pm@vger.kernel.org,
        Mariano Marciello <mmarciello@google.com>, google-soc@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX0yh2AKTpvkAN
 E7VmvWXg4JFej7CwQLexaUFyhk6KLBArykQiuPqlTOStKvnBBCCfNJbsTzr0aJWw4YXVudh1wCi
 LP/Xn3uSK7ikeXbzxJq3CFMmhF7oVFA=
X-Proofpoint-GUID: 0R1ylHzMmndNajFFUpAieyfPQiozA6YA
X-Proofpoint-ORIG-GUID: 0R1ylHzMmndNajFFUpAieyfPQiozA6YA
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bd6a4 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=cm27Pg_UAAAA:8 a=fzzUT357UHJ9MZPZUBsA:9
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX4gKQRnjO3sck
 /sJaZ19+PbLwYVdRyKGAAVGg1ri0mbVQxvS1ejUxvn2JnJ3YHRRzSQDcDlZZtdoMyuYQnRlDzZh
 LG2jtA6dST92c/JadZZEXYHjPdLhx2IHX4bMBLgbyY3i9Ez3VMEnW/2JFGDvZNaea9lpPbn+Kag
 D61Al0eyU2TayEl55RdeLq5bf16IPSJ9i8g4ZSFnvHQTG8RnG0JZg7iuGO6ySqDeB9ThPwmQepo
 jgE3PXBbXjWGEgdrwBYzamuPK0t7TJsLJpCBMorlqxxrj3gDP+rALqPkTXgOyv9yyWUDcF3890D
 1DQYIl0pUELxJyebuDEuVz7xEbtTPx2KeNR/3Cc2GOlT8o1xxu0h+UmI6n6/0ZOk3A2l1Xzo+uO
 2Po56bFDnYhbdcl4clSrK2KzwhL3xgDDXs02piTDO/uwxc24Q8HYu7H0yGYnRa76cyaCOKbIY27
 LE7PnJpmLzLI2AOIskA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_025533_797199_4F96E71D 
X-CRM114-Status: GOOD (  50.20  )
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

On Thu, Dec 10, 2026 at 9:01=E2=80=AFPM Brian Norris <briannorris@chromium.=
org> wrote:
>
> Hi Ulf,
>
> On Thu, Dec 10, 2026 at 03:58:20PM +0100, Ulf Hansson wrote:
> > On Wed, Nov 25, 2026 at 1:07=E2=80=AFAM Brian Norris <briannorris@chrom=
ium.org> wrote:
> > >
> > > The Central Power Manager (CPM) is a co-processor on the Google Tenso=
r
> > > SoCs, as used on Pixel phones. Among other features, CPM manages most=
 of
> > > the power domains on these SoCs. We talk to the CPM over a pair of
> > > mailboxes, and we hide many of these details beneath a
> > > cpm_send_message() API.
> > >
> > > Tensor SoCs consist of various regions called Subsystem Wrappers
> > > (SSWRP). SSWRPs and their sub-domains can be powered on and off by
> > > interfacing with the Local Power and Clock Manager (LPCM) associated
> > > with each SSWRP. Thus, the power-domain mapping tends to consist of a
> > > "LPCM ID" (the SSWRP) and a "subdomain ID", although the mappings are
> > > complicated enough we simply expose a single "power domain ID" in the
> > > device tree binding, and figure out the rest of the details by per-So=
C
> > > tables.
> > >
> > > Most of the complexity in this driver is in the hardware tables, and =
the
> > > mappings between domains.
> > >
> > > Because it may be useful both for reviewers familiar with the downstr=
eam
> > > Linux support for these devices, or for future developers looking at
> > > adapting/improving/adding further features later on, it's worth notin=
g
> > > some major deviations from the downstream drivers:
> > >
> > >  * Use auxiliary_bus. The whole CPM-interface structure was reworked =
for
> > >    upstream Linux, so rather than a bunch of DT nodes and platform
> > >    devices, most/all CPM services are simply instantiated as auxiliar=
y
> > >    devices from the CPM driver, and share the same CPM DT node.
> > >
> > >  * As a corollary to the DT restructuring: we eliminate the use of
> > >    per-domain DT nodes. Downstream DTs would describe each power doma=
in
> > >    as its own node (with #power-domain-cells =3D <0>), and a variety =
of
> > >    custom DT properties ("irq-safe", "always-on"). These are all enco=
ded
> > >    in the driver's per-SoC tables instead, and devices simply use a
> > >    single cell (power domain ID) to refer to which domain they use.
> > >
> > >  * Use devm more heavily
> > >
> > >  * Drop 'no-auto-resume' feature. This was a Pixel optimization to av=
oid
> > >    excessive power-on latency during system resume. It required unsou=
nd
> > >    overrides to basic genpd functionality. I assume it should be
> > >    replaced by more aggressive use of direct-complete eventually.
> > >
> > >  * Drop CPM_LGA_LSIO_S_CLI_GPIO_IRQ_SAFE_ID,
> > >    CPM_LGA_LSIO_N_CLI_GPIO_IRQ_SAFE_ID, and
> > >    CPM_LGA_LSIO_E_CLI_GPIO_IRQ_SAFE_ID. They were not actually used
> > >    downstream.
> > >
> > >  * Drop debugfs test helpers
> > >
> > >  * Replace a downstream "GENPD_FLAG_ALWAYS_ON" (but only during syste=
m
> > >    suspend) feature with simply applying GENPD_FLAG_ACTIVE_WAKEUP to =
the
> > >    SSWRP_AOC domain. This domain is for an "Always On Compute" subsys=
tem
> > >    on the SoC, but it also can be powered off temporarily for reset o=
r
> > >    similar. Any drivers for this component should simply manage its
> > >    wakeup status properly, to ensure it stays "on" in the appropriate
> > >    system suspend states.
> > >
> > > Signed-off-by: Brian Norris <briannorris@chromium.org>
> > > ---
> > >
> > > Changes in v2:
> > >  * Move pmdomain per-SoC info from .h to .c file
> > >  * Remove custom pmdomain debugfs 'state' (get/set on/off) file
> > >  * Restructure pmdomain SoC tables for simplicity and readability
> > >  * adapt to cpm_* interface changes (devm_cpm_register_rx_callback(),
> > >    ...)
>
>
> > > diff --git a/drivers/pmdomain/google/cpm-power-lga.c b/drivers/pmdoma=
in/google/cpm-power-lga.c
> > > new file mode 100644
> >
> > [...]
> >
> > > +static const struct cpm_power_domain_desc lga_pm_domains[] =3D {
> > > +       [PD_SSWRP_AOC] =3D {
> > > +               .name =3D "sswrp-aoc-pd",
> > > +               .type =3D CPM_PD_LPB,
> > > +               .lpb_id =3D LPB_ID_AOC,
> > > +               .flags =3D GENPD_FLAG_ACTIVE_WAKEUP,
> > > +               .on_at_init =3D true,
> > > +       },
> > > +       [PD_AOC_CORE] =3D {
> > > +               .name =3D "aoc-core-pd",
> > > +               .type =3D CPM_PD_LPCM,
> > > +               .lpcm_id =3D LPCM_GENPD_SSWRP_AOC,
> > > +               .subdomain_id =3D SUB_AOC_CORE,
> > > +               .on_at_init =3D true,
> > > +               .parent_id =3D PD_SSWRP_AOC,
> >
> > I think it's better to model the PM domain hierarchy properly with
> > separate PM domains/genpds.
>
> To be clear, I think I'm already doing this? See how cpm-power.c
> registers all domains (pm_genpd_init()) and then for those with
> .parent_id, locates the proper parent and calls
> pm_genpd_add_subdomain().
>
> > Moreover, we have generic power domain DT
> > bindings to use to describe parent/childs domains, I think it would be
> > better to use them rather than hard coding them here.
>
> May I ask: why? It feels like this complicates things (see below), and
> I'm not sure where it really reduces hard coding or makes things more
> flexible -- we need fairly large tables of fixed per-SoC details in
> either case, but now we need to split them across DT and driver, and
> avoid any mismatches.
>
> Is the main advantage in utilizing shared registration code (at the
> expense of a more complex DT binding)?

By describing them in DT, we can allow fw_devlink to see them and all
that comes with it.

>
> > Please see the power-domains-child-ids DT property along with the
> > genpd of helper function of_genpd_add_child_ids().
>
> I'm not sure if I understand your full suggestion, so I'd like to map
> out what I'm interpreting, and see whether the implications make sense.
>
> For the DT: it currently looks like:
>
>         cpm: power-controller {
>                 compatible =3D "google,lga-cpm";
>                 #power-domain-cells =3D <1>;
>                 #clock-cells =3D <1>;
>                 ...
>                 // potentially future additions, where CPM may control
>                 // an external PMIC or other components:
>                 pmic {
>                         ...
>                         regulators { ... };
>                         ...
>                 };
>         };
>
> I think you're essentially requesting:
>
>         cpm: system-controller {
>                 compatible =3D "google,lga-cpm";
>                 #clock-cells =3D <1>;
>                 ...
>                 cpm_pd: power-controller {
>                         // does this need its own 'compatible' ?
>
>                         #power-domain-cells =3D <1>;
>                         power-domains =3D <&cpm_pd PD_SSWRP_AOC>, /* ~21 =
more entries */ ...;
>                         power-domains-child-ids =3D <PD_AOC_CORE>, /* ~21=
 more entries */ ...;
>                 };

No, this looks awkward. The node has a cyclic dependency to itself.

Instead, the "cpm: system-controller" is probably the correct place to
specify the parent domain with a #power-domain-cells =3D <1>.

Then for the child power domains, a child node in DT should be used.
Along the lines of:

cpm_pd_child: power-controller {
      #power-domain-cells =3D <1>;
      power-domains =3D <&cpm PD_SSWRP_AOC>, /* ~21 more entries */ ...;
      power-domains-child-ids =3D <PD_AOC_CORE>, /* ~21 more entries */ ...=
;
};

>
>                 // potentially future additions, where CPM may control
>                 // an external PMIC or other components:
>                 pmic {
>                         ...
>                 };
>         };
>
> Notably, this requires a new node because I do not want 'cpm' to have
> its own 'power-domains' property -- doing so would create ambiguity for
> the other functions within this multi-device (i.e., it would appear to
> be describing domains that should also attach to the clock controller,
> reset controller, irqchip, ...).

Not sure what the problem is with that. We have plenty of cases where
a device node represents a provider of multiple types (clks,
power-domain, reset, etc).

In many of those case, it also make sense to spin of an auxiliary
device/driver per provider type from the parent platform driver.
Except that it makes sense from high level point of view, it also
allows us to put the clock driver in the clock subsystem and the
power-domain driver in pmdomain subsystem, for example. You should
probably do that here as well, if it makes sense of course.

>
> Is this structure what you're looking for?
>
> If so:
>
> This adds a little complication to clock handling. CPM clocks have a
> dependency on power domains. This is easily expressed today, where
> clocks come from the same 'cpm' node and can simply look up their known
> firmware-ID -> PD-ID mapping directly on the same node. Now, they need
> to find the 'cpm_pd' subnode for this. Doable, but would require
> teaching multiple drivers to memorize the 'power-controller' subnode
> name or some similar scheme. Is this what you'd like to see?
>
> (Or alternatives that seem worse: expose each clock as its own node,
> solely to attach 'power-domains' properties to them.)
>
> For of_genpd_add_child_ids(): because these will be self-referential /
> intra-provider children, it requires that we expose PDs
> (of_genpd_add_provider_onecell()) before linking the parents properly
> (of_genpd_add_child_ids()). That seems dangerous, and a regression from
> the current driver proposal. (We could possibly special-case
> 'parent_args.np =3D=3D np', but this gets messy if you start assuming
> genpd_xlate_onecell()... If I'm going this route, I'll see if I can fix
> this.)
>
> Let me know your thoughts, and I can try to prep v3.

See above.

Kind regards
Uffe

