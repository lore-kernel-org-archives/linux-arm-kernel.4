Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68125606A327
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 15:32:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zM0NR1Dd;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g2dReoj1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z3sOJSYG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9ui1mCwU6ButVn0wpEVJZ+n8Gw5PUHU7WiNVnWMqys4=; b=zM0NR1DddwhJxl
	aUwIBQ32nvc8iu4cYytp3ldDf6xLjmtRcN22eaA7Pwlps4IHH9b/I8NqyH91qoCb5Mhx7LKD+49vd
	ZTk5/xb+fcF9c5b2nyxdlQhmPDZQdbiv2qTYYUAsvv47Mt8ekUgeWyIkxZsDSqO92fTtDh3Yte6pM
	eLI/gpYH5KQrYKqkV0LBhj8x2gAZnC7xkmDI1rwSbwHx6AgsYicmPsW3rIQ/KXbYhHlk8wGDkMv18
	SYKP+X9jBFBQnoR4tNRn8YTmM33OFMLrqweqBoHOrc9iqpFqCdo2WaLgEtBex7SI8bbekPKvTSzQS
	U8aTO4OcRFdNTHzqg6YQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2bV-00000001AXm-3iFx;
	Fri, 11 Dec 2026 15:32:13 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2bQ-00000001AVe-3PJt
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 15:32:12 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvMTD2303953
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 15:32:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9ui1mCwU6ButVn0wpEVJZ+n8Gw5PUHU7WiNVnWMqys4=; b=g2dReoj1zxCfTtx+
	0Fx9LxaQTFo039+xHEBnbhCyNbbj2ALhsiE8yVSMH4Fj4LHLCKf5RbJ7YCo7Ji4k
	gfp39ZBe3srgkj23P9ryKb409xoF6g2h7lIDsFCFu9rjrZo7sjJyPn0aAwt/FDCN
	QKAN1ZN08//vPdWgxI6SNb3j6piZ0GGtHRN4hpynQ0VcKf/XqJKo9afXwV0nsFjQ
	0jPIF74vXvIUgZXFWhJJi7dEVCbOyLPzAHTAe6nNYfUc0vJirSuo0Hu2Af94r7FB
	ov4Tovx09+qN3KvDaJW5FC/bm7DSqbaPKCCzM54rnWJnmCaGVZLctKcQQ/q5u1Xw
	fsql+Q==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukhv63-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 15:32:07 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f05b674e3eso12187775ad.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 07:32:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797003126; cv=none;
        d=google.com; s=arc-20260327;
        b=UXiTDmXEH7wBs5R0mtaRGs+TLwwyOkbmjOZWWwKqgNnMIweZWaKESxB2d47VLhwKOy
         v9Cxnx2b1gOUrP3BJjAPhloJS82dJatktgR6nWlFXEK5eMIYFLkS0RSNjR1i7qXIY8Tu
         qty+hOfVZQ+lMscoB8WNk2YmqfUzxPlU6I2aGehtnxyCmrCUf4IRwyF37uTv44qA9nt+
         a+0HUMNuAPxxxgm8e3maz03ZO4Tg1N39vAKRgafq4YDq41jXWc+JspUsyTHgDCib/ph6
         noftnDW1gAmH+b7saAFYM8+zG61e6Uy1xp7F9OEcZvU4qcQmr4Mp6Yx/DMYzhLPEfhOq
         ApEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9ui1mCwU6ButVn0wpEVJZ+n8Gw5PUHU7WiNVnWMqys4=;
        fh=3z/dR6KhWP57c1smMreXdYkCVm3mTOjToWCq5Br9LE0=;
        b=QnpJa2uYpEtnaM+Jsen6AUIBjl9BNVfbzfgb0KkolS2Z65EU2GeFflw3WFAgb7rcFq
         QChFZy4A3NFOjp0aqhJ0YLL+UYP7YFhmV9MTcorvPlhiOJsG/JZzi/fsZcVtNe2AhEu9
         FISpzaAL4sBe/dz1B1gBbwn54eCrj7b5cSVN6PYzB6BdBAflEif6uvXJuCL8e7Yq3lm9
         PAtPUGnNffRh5H1anyepv89Or4E1t253UXGrt7irrx+lbjEwwh8HCfFmE/db843ls+U4
         ln8KttQ9sfQxjhmliOHrG8KgwswzEl82UDM3x0Jgiw1JyMoFqm8ApcGvoanU54gkTc6d
         j4DA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797003126; x=1797607926; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9ui1mCwU6ButVn0wpEVJZ+n8Gw5PUHU7WiNVnWMqys4=;
        b=Z3sOJSYGQo+l9E71LpiIedlKOPOR7q8dKT+qIo7CbOiuK6940zsLhsEc8WYJOx4kng
         laZ/NnblL08wLDC1vFHnZGdfY01cGoTDf/ayyfl87RSxhYG4U8QTEm3mjI6bok4YVzp/
         Q6JzbPxeBNFg6AAQMdNBfjAgqLHZZtUDsWdNKtxr0v4zq8sqRvwjNHWvH4M4kxzdcrFN
         sXq/v5x9bv13sFmHxTI6eE0/cKPAyn+usnYFyXoD++0SpsqLke8htfcL0ySmyTldZ7XK
         hMTaBlmEFi0RTWnvrfOrVEiSuZHeetJg4IkBHntUAfISe05X2aGqzlhE0QFWj+Y1sbeT
         tXYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003126; x=1797607926;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9ui1mCwU6ButVn0wpEVJZ+n8Gw5PUHU7WiNVnWMqys4=;
        b=WrSHDyUmE9IJZd6povUFFTwuj6w6ejucscXHp0LsXm7+MyRTZoGefvw7db5jNI37S4
         Gxz9nAoQsdbqgeFFMZzKcZuM1tzbfg72CgtcDyXXmKXYrBcJMgmQNDbVURivTrRspg82
         W6mnBQIBHPYiV8Qi/KsKyVc4Az2+ggsxUdGnwEK+/nMc5TUQmfEjQzJIe4bSgxl9VxLd
         6ASPwTgsuZbayy+mvNDnzSLr/Aq/pCqaqXJxGvvsk2r03LgugvA2fFzjokTDBGYYqExh
         wAXTJcPyB9Hn62tyBlaWbPg8jAktmL4qCAqlCjwX32Cr+psJHppSjsIEgxt2r1BILBnS
         pjUw==
X-Forwarded-Encrypted: i=1; AL+hErHyAoOB3++x8sPzu7T1P866KKJh5WmSPMCBQ+APf2sFF5jADBb+Cj1pLh8JoDzAX5ufamM+/ee/TlAEzjQz3CuB@lists.infradead.org
X-Gm-Message-State: AB4q+uFN91ODO750yQJCtwdX5AImcNvVW/fVirrRxQm7k2OItjjBq4vD
	xmtP+iqhuJenzfJq0ImdHekI4sd8xoEGnsoNDyUVU3fKpqtWIsrr2lBkfHyZBg/EgW8dKKQn9aZ
	6s/QBEOa/YXeJIXJIcfpb3W1jNqRdUYc22dnLYk1M69wmnSwY90EfR6RrpEmzTE7gv9ObZsy3XY
	TPNyEG86DorikWjaxj35hJuobA9gDg2L78cXc1iWPx4+9ZFp1Nyf8Q
X-Gm-Gg: AZFdTZeTagEWEL/a5TUtDtPcJ6BQzc5M7eokwXSWlIgC94ROEC7cwfnxlRUJ9ur9aC/
	GHuE4ADG5Vcoqe5VI2oaxve9Uk21phANw5dvU+glyqoCzj/tUSx7o6gzP0UTMD2VhsKZ79m0d/F
	VZPv8n+W4fn1YZ/YAOhNn/KKdpHwQQVPSZIlBIX24rlbjMVviCjRFNiU8+H6DDlehfjZRy
X-Received: by 2002:a17:902:cf4a:b0:2e9:4175:3065 with SMTP id d9443c01a7336-2f47b59a41amr34560515ad.4.1797003126401;
        Fri, 11 Dec 2026 07:32:06 -0800 (PST)
X-Received: by 2002:a17:902:cf4a:b0:2e9:4175:3065 with SMTP id
 d9443c01a7336-2f47b59a41amr34559995ad.4.1797003125842; Fri, 11 Dec 2026
 07:32:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
 <20261201-meson-drm-create-hdmitx-phy-v6-7-5ccdf57a6cf5@aliel.fr>
 <CAPx+jO_xhY+xmQ+6Mcj2OhKN3P9J-wWv=qJVB6gXk6GJ_n-KnQ@mail.gmail.com> <66df53ae-469f-412c-bec8-29652ec65eca@linaro.org>
In-Reply-To: <66df53ae-469f-412c-bec8-29652ec65eca@linaro.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:31:54 +0100
X-Gm-Features: Aa3M54o0AHyDZKzV7xTB8re2JQy-tjE6ZCuWHLIgFxcrYzvUgzyQ99gUq9qfpQc
Message-ID: <CAPx+jO8U6-AcVDoHaWKQyXT0vNekLXWPNH3KHrkVJTxZfCRyvg@mail.gmail.com>
Subject: Re: [PATCH v6 07/13] pmdomain: amlogic: meson-ee-pwrc: power up
 memories for boot-enabled domains
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: linux-kernel-dev@aliel.fr, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org,
        linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org,
        linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: Xx1X8LKler4ancyCQSXrBNjTWJT7Lfrz
X-Proofpoint-ORIG-GUID: Xx1X8LKler4ancyCQSXrBNjTWJT7Lfrz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX1q/8kXyypqKK
 DIVAgvvRk73ARbfclliC2tqGRW6S/N7pNLJO+pkfR4F4gUiRfymU4cuHWfk033wddc2+I2tnKoN
 iJKs8nU6kTMgqNC4otiMpkcOqNswiJGTx24nhRd4qUn8mTnGGuN1LVndzAcAU4LcFCPVDJPrwic
 UbdGL9Y7DkK/bsiE77kHXHBVsc9xFQlCZ5e5sNZYW7DKPKrkQv/ELzoJTJDh3U0I8G/F7jPivOm
 xgCH5MqTVyjmehtuWwu1KRL0Pq8oNEHOUGyvEYJlOVonDN5hmWg1zQSG36osfF1XGEKoHJLs1fv
 tA1ZVvcX9ayzxN23QrB3rdS8iYwXXrtCNePQnSoHWOlAk8eEW+JgZR38BdhBAovHmbDm8EcnjBi
 Fg7dUlHTCqeWw+ovOIeUV8Ewaf6aaSUGDxkJmVQ5gTZ8L4JTQg8QtcRwRMxucNq//GA+fLVa3l9
 cMrQC752d76sdYcQCMQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX3u7aP9cCikbo
 w9Hg8bpY3I+4I2w+0KWRNqHjF44as8z49xpcq739uFQitcSQGy5SVEjUvl4ucOECGXKhzrhJJ3K
 k8LnrTp+7uWbfC+tEv9a11+2zn8yc+Y=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1c1777 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=KKAkSRfTAAAA:8 a=VwQbUJbxAAAA:8
 a=ez_H8jcoNtZoNmzgZRYA:9 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_073210_452031_94010570 
X-CRM114-Status: GOOD (  21.95  )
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 4:05=E2=80=AFPM Neil Armstrong
<neil.armstrong@linaro.org> wrote:
>
> On 12/11/26 15:36, Ulf Hansson wrote:
> > On Tue, Dec 1, 2026 at 9:14=E2=80=AFPM Ronald Claveau via B4 Relay
> > <devnull+linux-kernel-dev.aliel.fr@kernel.org> wrote:
> >>
> >> From: Ronald Claveau <linux-kernel-dev@aliel.fr>
> >>
> >> When a power domain is found already powered on at probe time (typical=
ly
> >> the VPU domain left enabled by the bootloader), the driver registers t=
he
> >> genpd in the ON state with GENPD_FLAG_ALWAYS_ON and never calls
> >> meson_ee_pwrc_on(). As a result, the memory power-down bits of the dom=
ain
> >> are not touched.
> >>
> >> pwrc_ee_is_powered_off() only checks the top-level sleep bit, so a
> >> bootloader that enabled the VPU without waking every memory block
> >> leaves those memories powered down, and nothing in the genpd framework
> >> will wake them since pm_runtime_resume_and_get() is a no-op for an
> >> always-on domain.
> >>
> >> This is a preparatory change: a following patch drops the explicit
> >> HHI_MEM_PD_REG0 write from the meson_dw_hdmi driver, which relies on t=
he
> >> power domain to power the HDMITX memory.
> >>
> >> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
> >
> > This looks like a standalone improvement for the pmdomain driver that
> > I could pick up for v7.5? Please let me know if you want me to queue
> > this.
>
> Yes please queue it, and add my:
> Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks, done!

