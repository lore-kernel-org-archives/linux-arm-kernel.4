Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86912606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 08:37:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QfsWtgPt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=mm74CltP;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JkLpUUv+;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ivonSIcU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EbJbtdkE9HvCSHrE6hxBXNy7cXxXFZusxD5vDAq0zEQ=; b=QfsWtgPtxa9eYL
	mVeo5PDslimedoMoJ9yIy/+vap9SSD5LqXjZwbG/a2VdX/o/qm8aTMnZem12gE0nmtcoq1k/nDiXu
	VzbS/Tz6uwQPRaaPjFjNHsmT6G77UFERrSq9aLJSy1rFVNAZpSGdj2OauNO5IrVlbp6HiExr0asER
	XZ8a383RyJMKvAhY5uZVhHwFWmgNcPorCqd1EFTOCPqGPN2EFPl9AUjoyGwfU+a4TG2AIptfeJjCs
	gngYzkjeXbdJyONrW3CTqU596dCRm9BBKO/d7irOptLjIYQIJejlkwTP/+msHUuVIXutaQ0v+xFY5
	Yj1WLNRP45V/JfN70S9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJLy-000000073HS-1j3X;
	Tue, 01 Dec 2026 08:36:46 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJLv-000000073Fh-40Vb
	for linux-arm-kernel@bombadil.infradead.org;
	Tue, 01 Dec 2026 08:36:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=EbJbtdkE9HvCSHrE6hxBXNy7cXxXFZusxD5vDAq0zEQ=; b=mm74CltPh0Fp4+x1nrd4qFH4as
	6htFfoy+W5CYPNOC0v6Z8ATqX1XL7pMFyTsoaSuJKjwDO+Wp9MWsQM8bm/uY+WJzcIHMuNF1uSZz6
	y6A3x6Fdi/ROZMDMKI1+nuor+YAdv00y0NOEqfPIrY6FJhLoyNiYPzpEsgignzt1rpv5kD4neN1Df
	a0kcc6+sW1yCCTpkglSUnwNtBpQbVZmsMtdtwxrUvFByeAIPAGqCYYINbkCQcT75RAKpJp5fgmeUJ
	hKFnwr57k/T/lf2ygtQ8hHm/zvQyCINo3y7Flpymd3vMVIVCJqMN5vkazxBoIUkGYNoNFeUTRUe4m
	BDkRUKZQ==;
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJLr-0000000Anu7-0Fwi
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 08:36:41 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B16nY5M1232552
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 08:36:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EbJbtdkE9HvCSHrE6hxBXNy7cXxXFZusxD5vDAq0zEQ=; b=JkLpUUv+XzI7zVkt
	tF+av1CsD1nlkRV+SJmnxOXMTLgbdctveOK0HgQx/im32/0qbE6utiA++l6AGoOO
	VPrDO5kJU/vUSfztvK/v4zSFXYodXEEXI8dGYIGrd9MNV3WREKnUNpAj3jPLmJQS
	kYHx63PqU8mo8/dOlK5y0iGtdR2OtA6lA0iXmNxyNHIUdAaGvl9n4eiVCfID2s1v
	PzdeuJDC4z2ZVwP1XGoGrYiyDQJcw20p/AGH/yh/kDviOqtpb0EPpH0BTZkpMdUT
	9Jv1sfh+CBx4cTabIJhxfbrB/hlgT3Trpj/nXgT4ZH/8Jy/KZjCqBxRzo0gWSfnH
	CSPHDQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadge7w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 08:36:36 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so7030844a91.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 00:36:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796114196; cv=none;
        d=google.com; s=arc-20260327;
        b=eEyborlpiDEm6BQJ6zeD08wFwU45wop+ykr1ncH+KuBSctbVwtCB9pDRyeqWumt5Ug
         uPzfY0dr2KordOIEEy+pdnWpSIQLYXWVIfkZX41Z2K+/2kbc1ocysWTbzwIwV7egCEww
         mqe5MJ8xYoS5skTj7xx+dci8Ak5NXldfHj7XoV5Mq5nWFTiAnWQrKT8CYowj4zruO3gD
         j8mN15LP4if6sWJlE7JEERODJ9PZgxk62C1FMxrXFfEzBof7HO+opyr8ILq4N9NUD3Yl
         LW/pNj9d7m6aVfsuviHN3XRzTx895YzFDaILDI3Yq1mHv9Rwh4JNlKjy07AuSHF16Tq1
         jltQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EbJbtdkE9HvCSHrE6hxBXNy7cXxXFZusxD5vDAq0zEQ=;
        fh=j0fEwJ/g/883MTq75UqSgKqtyN748zdVPD1hjShK7ws=;
        b=LjPwu6pWhkacuZ04LLZJirppkrCGySwC/keFcc2U8yApxQZOgHxCKz10iqN6TJ/LMC
         Bk4f0lmkV4GU2otZ+dny/z6pVgQvWPbqMXEd+hWEXcg/E3GJeAKVMDDLXGS/jpUOWrqj
         IpsEljVFwCc5fysLGm2wB5FlrpLiHfeiUdbm+NjBMMpCp2yIHDhADd12K+UlKOmD7P0x
         Lik1KsBfQ6GfehqTgTflmki7tQSpXAMjudAJvDQeXFzHsqf4/yfTbY27zp/oaL3odFZk
         TZ9J6J6JBswvcEAvLHVZ/cftkbdOs3O8VNdtx93rPFwAQbpxsFodsR395y9wxodkbfDn
         TgRA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796114196; x=1796718996; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EbJbtdkE9HvCSHrE6hxBXNy7cXxXFZusxD5vDAq0zEQ=;
        b=ivonSIcUHcx8wVCzH+QjIWeH8LO/KYzV4dzxUcCHtVCYsyqyKi9nAC+srQ3nyToEmZ
         yyvlbzrlHCbThLI3p6qxohSZZ+lcO5ENJNTp0B3IgbHPpeBhniw80R6ONQxYtVgdaPWO
         55vQv06xuYNbHJZvWDGes/cLmmNcEa7uDEbBx8zVmn2kly7yX646ooxCj+xAEVv2zrH0
         eO0TydxexPNmhOp3mfqp3GTnB7yy0zjRJBvK43JBTNs+3Mad66naHIAUcCbx+k3q2rhw
         mi64OQT4bKkzb3+Eozl+IhkhXg9NG95gGecFfflAGs79Qz7mjr5BZwZh5XLH+uzzY4du
         EY7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114196; x=1796718996;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EbJbtdkE9HvCSHrE6hxBXNy7cXxXFZusxD5vDAq0zEQ=;
        b=UF+Sf5o286z93zA/b5D4cUovH/APwD713VpPGElnwWY3dymEyNLwK75xUyx1ccQtVH
         QvPVjhZR6zf91SERTc4VyvYBbYpCoXdhXfLD2WZ/Th+4GF/Uv8X4bYoSFo0nhZ3cNMoe
         FJ6mJ1Bbr7PMYp85soaKAdHRrR9LcCX0XBmSLAwEPanlQvtozbenLDHlfcpZxUnzDfix
         n/Tmd9TBX6YTP6auKdcXaVcv5IEGpHTHC3iOvlwQL6/JjyzbEUrZjknrRx1MYsxzPpiR
         Uwus+f1zqTbbKCmrty+7+FwOhqIX+xxCbEkGFXYsrfQRFcpQ7GnbvxhvZ3M0QoLL+KuU
         oULA==
X-Forwarded-Encrypted: i=1; AL+hErFUSPt9VoEit3Y+xCCuXZyJaFXEmwGFpyzQjTTw8pGd2NMoxwFFs5DLSlR3B/G3uf9m5Zc1ootbmL0pPd4Jwr+E@lists.infradead.org
X-Gm-Message-State: APuU4Z+VHXQVshdXyKGHSr36TRr/Q7f+MltBiDZgVm+6OUsluz3ibnYv
	42s4LrUgdXoETrE/zwPBxWJhyXTM6nkbr+96hX9z8xvXvXK1Gh/wLG2rarXN5uvm//3xTcTAAmH
	KJmzDmmpLAOm8CoekvX9In1CEUo+CmUD09FQTEkBp0sgutS+EHamjfMUvDbi1p1Sn3WhDdOb8N9
	RtEddXFBkVKz2F5fofEJ8/H5cW96W9Yn3MufiNBoxxzi++SpjqU8vj
X-Gm-Gg: AZFdTZdOhxwnZwANnDHpDStNDP2f9pbToJwvzjLTDXCpGM56vQLsLU2CXXaJiLmJUVO
	UEtglrujq+YETtEfpoSIZjVt1OcqscOCsvycoUnPnl2ad5QAYLbh9ftDKC/5fOMNoLFja/dTT6l
	NMCKqK+FejkHQw9xkxzp/MGTV5U0FgvM1rJJUovkY+FQRjtQ79TH0Hzlu5sA==
X-Received: by 2002:a17:90b:5287:b0:3b0:d35d:bb86 with SMTP id 98e67ed59e1d1-3b41c8fe261mr36257140a91.15.1796114195822;
        Tue, 01 Dec 2026 00:36:35 -0800 (PST)
X-Received: by 2002:a17:90b:5287:b0:3b0:d35d:bb86 with SMTP id
 98e67ed59e1d1-3b41c8fe261mr36257112a91.15.1796114195334; Tue, 01 Dec 2026
 00:36:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120-zx29usb-v1-0-b0433258e51b@gmail.com> <20261120-zx29usb-v1-3-b0433258e51b@gmail.com>
 <CAPx+jO_zuvcNnBWqUKJHJ246xEDb=FbN6FYKcrN+p6ERmjg2tQ@mail.gmail.com> <qBBdBMwWSaK2Eq9RGMmPfg@gmail.com>
In-Reply-To: <qBBdBMwWSaK2Eq9RGMmPfg@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 09:36:24 +0100
X-Gm-Features: Aa3M54qZCp23OmPo4t32xjWJdJKFa4uUaaXXh1cJPFf2BmV1k5GPCJlVqOBSdug
Message-ID: <CAPx+jO-TqJzaamp+d8mEyKKYKP3a_qyXimh=GTRzTPRyR9Ok6Q@mail.gmail.com>
Subject: Re: [PATCH 3/6] pmdomain: zte: Add a zx297520v3 power domain driver
To: =?UTF-8?Q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>, Lee Jones <lee@kernel.org>,
        Ulf Hansson <ulfh@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>,
        Navid Ghahremani <ghahramani.navid@gmail.com>,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, mfd@lists.linux.dev,
        linux-pm@vger.kernel.org, linux-phy@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: gsYmQFIbka1bkCaPEgsXcQAhjeZMXeSy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfX8RLIT5GBso5u
 9SCK4+zEhUAhtC0+mTt1jXNaXnc7XhP1QTHr4EmbZJqSIkNAfGicNBHT8WOHJHaRX42r7zCovRt
 5aRODIYrg3MMJ39v0Zz4MmLm/iooK1MV1ZgvBCw/Ft9VcrS6w14W/04KNjlDHCOJqPD5pwN45fE
 yBo8XLDJkkITWCLmZh2YMXpS/jCPk8mkRGTvE2KyUJsYXBN+tbkSuXjVKIBN3hdWvr8z0jRlhEB
 gXqqPURhj2ZhdAhpKk6guadYdOZfwU0k3OJYfKEy39Mf+C/npFZXP3A34BIIUhV7C+U1N56kJ4E
 0BYRz9SLJApkxvpGxPFMYMe2QBALw/C/yHjLv8muBLXpvf0FeouG1eZ5sC7zpVt52rSYBZWgN8y
 Cl4jSA2kQEXwfjVJ5Udm4cPeCdcsi1DeBJ0kTwTMLgE8qdHq6W+OOF0ZyrdBJJZW/KFSAWBemSN
 N7LGdFm72i9rTJISrOw==
X-Proofpoint-ORIG-GUID: gsYmQFIbka1bkCaPEgsXcQAhjeZMXeSy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfXy0hwxBepqNlv
 qOcbJaAKprL5v146pnUJ6TYP+RHmZ0eKoppUl4qw0mHOzqSojA557ELfu/KV2qVK8L9FQCZycBN
 ncHkiRFes2Cj4f6Up2TB40TZw1GNxwo=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0e8714 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=BqzBqfVobp0Nmh0kSMIA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010034
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_083640_016060_561C54DD 
X-CRM114-Status: GOOD (  30.44  )
X-Spam-Score: -0.9 (/)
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 7:09=E2=80=AFPM Stefan D=C3=B6singer
<stefandoesinger@gmail.com> wrote:
>
> Hi Ulf,
>
> Thanks for the review!
>
> Am Donnerstag, 26. November 2026, 15:26:20 Ostafrikanische Zeit schrieb U=
lf
> Hansson:
> > This doesn't belong in this particular driver, but rather in the genpd
> > core. In fact, we have a proposed patch [1] that is being discussed;
> > but the bigger question is if we need genpd provider drivers to be
> > removable at all.
> >
> > What is your use case for this?
>
> It's extrapolated from the clock system maintainer's request to keep clk
> drivers buildable as modules. The pmdomain is even less critical than clk=
 and
> can easily be unloaded and reloaded, even though I don't see much practic=
al
> application.
>
> I see the following options, in order of preference:
>
> 1) Simply remove the device_link_add() call from the driver and add a lin=
e to
> the patch description that this is deliberate to maybe shut up Sashiko.
>

I suggest to start with that and consider a fix/improvement on top.

> 2) Set .suppress_bind_attrs =3D true and make the option bool.
>
> Note that the MFD parent is tristate and unbindable, but that should be o=
k as
> the pmdomain consumers target its own node.
>
> .suppress_bind_attrs =3D true combined with tristate isn't going to help.=
 Unlike
> the phy subsystem, pmdomain doesn't hold a reference to the driver, so yo=
u can
> rmmod the pmdomain driver while there are active consumers.

Yeah, we need to manage module_init/exit as well, to prevent the
module from being unloaded.

On the other hand, if there really is a use case for this, perhaps we
should accept the patch that is for discussion [1]. If you think it
makes sense, please reply to that patch.

Kind regards
Uffe

[1]
https://lore.kernel.org/all/20261112-01-pm-device-link-v1-1-8932e0862378@ke=
rnel.org/

