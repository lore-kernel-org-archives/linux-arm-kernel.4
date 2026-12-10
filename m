Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 930F1606A680
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:58:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Jg1ovjeN;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ajCPhWEL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ai0ekfDu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nBRct1mlc4+fwABGlyZ8cjjJI+Kff3UuApaSGp27BHc=; b=Jg1ovjeNIqu1b3
	LT09F7QNuyXazkO+VIdSlXgbcKxUgrp3L83DsCcYswyRI2atT4G3ijOfIZKFVsQfZA6VifdRSyAYJ
	glFFEKoe+JzGIw1V7SKqF7RyzbSg+UwMxB4itvJosfvjSxwRwxaWyY7SU83lvQgnyuBxa0k2FeUvO
	zQWaipOW934HiK3YccWNNwoFXGP2aytS+KWoXs8Id/ge5osWnUkMsX23khh4FlyROcIAlEA8ia6Sm
	EoS4plP1NlZH4q9RZW2bX0EeZUW+nYhVRXP72y7i0AbldcvB1XR2Ospa259mraqAlH3NrA8mXQsZE
	xnpe1HYUB9DOcNdullaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfba-0000000FdAw-2EXE;
	Thu, 10 Dec 2026 14:58:46 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfbP-0000000Fcyz-0eTz
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:58:40 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BACtVGP097968
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 14:58:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nBRct1mlc4+fwABGlyZ8cjjJI+Kff3UuApaSGp27BHc=; b=ajCPhWELOTQaWJyi
	AIQ+8gsBkn0llzS1H3839pJ/PZNpwG69wyJbhXdeZSGShj/OkpcB/xfC+9QYVyfy
	GqopbgtjQjGroQebPSe2s5v8Ae4XChRI9+piZTYyyGErPgshOaxx0EtET58x6zEB
	0QoDZx99DVQe6qA+/VlaL7BayQr6RE55gWmm3i0F+4cbBQG2nXjaUJyLF8sce+a8
	SG0PVXdVH3qEwWfN1H9Ok+YWRcY9jyhx5XTLOeda6KOz7vkuVbv/ywN0u97GUgen
	Fq7QSn0heXUR5uXhvuqdJtvyekrH7NukUJ/aKy4fiOEhikt8UlucHoFnPcK6U5kL
	wybALw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnghr0v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 14:58:33 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b930598cf0so4246781b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 06:58:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796914713; cv=none;
        d=google.com; s=arc-20260327;
        b=jiiSCKjSGBQDfiIvj/mod25lA/72AWyLrj/1K0Zan1FNI4qX91jlWJ72KdKhB/A/0o
         /P+eqngAsU4clOZGs6QE8j3UVKE9srVsxc6k+XDiftCIdFKxtDiz/jWGu4SoJ8ZG5o/P
         hE0xtlNt1bWoO1AuNg03ZB+eo/lpnNmMjODv7eBmnuhJ0Ldk+WFcv2k0KciR3uon6V8U
         ldUzHerrr5V+BETYw6LklUZmmckjCTvPHP3swiIalO2e8F+B3+sB2MHD3CiwpU+v/JjY
         X4KF3JtMt3h1zoi7VcCqT2VRiQeRs1yAnCw35RZnhyvk+fTCLxMhTR+zOer6ZTHdZLGW
         S6yQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nBRct1mlc4+fwABGlyZ8cjjJI+Kff3UuApaSGp27BHc=;
        fh=Ygx/IeI5yLaXLdXxrzT2b8svZn3vVW6t7ChBUkDLj+0=;
        b=dNqFubX0UWy8B+DBfjDJGsytUVkabcTpYJARhpSZrWrN2FZUZ07Uhg9XmYv2mjPg8a
         dAiGtRiycBtlzXaXhPw0n59V75i/nCEzUOSYkPA2hHTt0ECBkMfAsDEdULVQXALF7fZ3
         H6RKzPQvcOUg11uXQIfMx//S2RQixq/DcJS3OL4crQPNQJ6zgbsUK6k02K1aKwoHu3tF
         DCxHJ8+7PsLXwcQE3Zu8b9QRovccxe1tI0KMJCfjuYznsD+dyar9ZuIEkiSVJTTaJ/bo
         OdtDwLOVdh3gWCtSTTHHfj8/f8AXOvsQicp7atZIzDDj1Wgw5xUwO3wLB4I7NWGaC44M
         nTtQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796914713; x=1797519513; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nBRct1mlc4+fwABGlyZ8cjjJI+Kff3UuApaSGp27BHc=;
        b=ai0ekfDuN+spRnsz0/8RKVS0P7o6+Fid0E7PTvWO5XnUB1clm6m1lCPIP+udTvpvK+
         gN6K+SakspVCczLuax7tyQA0ndyWMPFE3yOW/jJC1mcoHPlhnyUfmyoiNBUUZAy4+MmU
         gScLXFG0KUGD5Y8R0wX7Si73vEoiAQJxDZfB8JZREor42FUBEg0V4JF3GctHDbNh2iZR
         oFS1+008fF40nm8k0BHiwGt8lxz+OChNYwBMWGVSgMu214N2WxL+K2njf5aA9tb6G25A
         oyzpcOoZVsuzFq2mecFc9lXEpaqcOw+uHBvpZBC7oshYn3ug6hO29QsZaeV6SC1j2/iY
         4uTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914713; x=1797519513;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nBRct1mlc4+fwABGlyZ8cjjJI+Kff3UuApaSGp27BHc=;
        b=MTdc9/d113x+rB0nrpkI7FSKdzYQ8/5LkUyqgvHjmIzK4wtLAnqw/tQC//5P7zYj9p
         DxYLF1OuA/sBz+N7vxYQQeFTfR/rkuYslP4xLI8Hm29NR6nazT1YIVUwxh+9mbD9ht9B
         3qMgwoLU4+u5MNNzSQhuIn4hoqvyzoudCgXq/73lJbCfKjh5Z6rG9wo0Un5TfmmE0TIa
         vmG4+SAJb2ZNaK+AvotbO0AtM24k8m0Sg6JESVu1PQYDGOIQ7vERNTr2TUM/NwoxSd68
         LACgDDP6bS/zDN14DNCF6CmizTCHGVbVPkAlZIUxEyXMubvEn9AMQD2ZwHWYfo8Tc09g
         Kwlg==
X-Forwarded-Encrypted: i=1; AL+hErFDqGg1IfD64Oa79vP44mGasZ95MR6yb8V7R4b/IneVZ6FPsh74Vba2w9g2wjm1/qEmBSn3SAhZDwDTQzWaQR3R@lists.infradead.org
X-Gm-Message-State: AB4q+uFtT78oY0AH6iqrxVp56kueb5Njqe3c3Rea3tKJWB0ZHTqrspFE
	3hm6doHZidmPwcuC52xElV9UgUqgQXBZLi6atQXO6A/ESzCtZd/SmjXordueZhC+2/1R6sglr/m
	yNmGFGKQgdgtz+i6DnRENwPkbTvHV1DiBLqL/OPq7yFcmLTxu6J4YXnHDP6adfGmrnC8Nz/4RH1
	3FolO7EchrYT3+hKrKF5hiWQb3b5JHzcWFMaGwfDRAg9h03s8UWgun
X-Gm-Gg: AZFdTZeSEHp1Rkmq88CvLjTXL0ZVRZ6cROMC91jjUI2DAqlmF5gjY6ZkKdtOkmb/vMF
	L9R3y8nFfOgRg/LJ5flFAXpi3S2uhKEx40SzF84p/PkE1wg3lepZw4xlQZeAHBu1Ox5R3UdLhiN
	OH5CVilIXsB04V/gzVcbVJUCRjGL7Yef2Ef4X0zeq4v+xb79+cZKd1LXBkCw==
X-Received: by 2002:a05:6a00:2383:b0:8e1:851a:3c97 with SMTP id d2e1a72fcca58-8e5003a27fdmr6997261b3a.46.1796914712469;
        Thu, 10 Dec 2026 06:58:32 -0800 (PST)
X-Received: by 2002:a05:6a00:2383:b0:8e1:851a:3c97 with SMTP id
 d2e1a72fcca58-8e5003a27fdmr6997211b3a.46.1796914711838; Thu, 10 Dec 2026
 06:58:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125000349.3385325-1-briannorris@chromium.org> <20261124160343.v2.3.I42273470eab028b2ae2e128d338783b5bdcb4e55@changeid>
In-Reply-To: <20261124160343.v2.3.I42273470eab028b2ae2e128d338783b5bdcb4e55@changeid>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:58:20 +0100
X-Gm-Features: Aa3M54qMXw4shmL32EhtQ8-PBYzSJcYcrtjHE-43a0XAbyAlTssH9950dh2T_JM
Message-ID: <CAPx+jO_Pjjqu3usy1XczyvMOH-Q+tgkZZF5xfTBpxFDJsAAgiA@mail.gmail.com>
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
X-Proofpoint-ORIG-GUID: 4kvFDwECMR8ei5Hga2SkHX0QYauvTfQz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1OSBTYWx0ZWRfX1Gotzengp1Iw
 yNaCFDqMFw3p+E5Qxdh20Ya4Et651F1BfiOAB5SEs3Vw6UlX/eULZ3XUgVng29HeL4GlRlJC5KN
 f23j71PStASFfN2yO+O1shW3pIpAyNRS+nyRq0ldLoRYCCbdW7+kmWQL7PVAm64K9j5+9GwaPrO
 4JmnwWfsPa56VdTCOK3xC6ZwDq6+/l+cThyQ7vmV8aVWzX6K3KPcG2oPxwX25BMIw9pmKN6NG2A
 T2RonnRkeTuVZO1InZfpQ9hrAAXXK2GKaipsEVvnknELiXNLE6Ek2xRaY7t3eI1qcRzrBo1KRfa
 sECik9rdgzdzSrmeaS7S1dvU6zfiSBC9TCUolYsACCvq2x6XYlXBitFFlmvOp74mwZ3H59fHXD3
 pcwh1s44872oPN/rYUdcUIF105kTg3wGU7vcvAD1y4rRhKF6TjoHdRcwnH23axIjuzn7eFGUGWH
 WsAOEBrjrASh0NlGgwA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1OSBTYWx0ZWRfX+JtLh9aFWmnL
 /0m3oXro/w/D2XbnAdjC0lqwUc7Tjo3RACYrFKEHt3QYKfFKPkJOOpvcOqIsA5N05Ki5joOIq7e
 zNOARkk+Lg/2QNW/chsAEHMH4ljv+IY=
X-Proofpoint-GUID: 4kvFDwECMR8ei5Hga2SkHX0QYauvTfQz
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1abe19 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=cm27Pg_UAAAA:8 a=tD_RTJTfoGpxSQ6_fQ0A:9
 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100059
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_065835_330735_57EBC450 
X-CRM114-Status: GOOD (  40.12  )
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

On Wed, Nov 25, 2026 at 1:07=E2=80=AFAM Brian Norris <briannorris@chromium.=
org> wrote:
>
> The Central Power Manager (CPM) is a co-processor on the Google Tensor
> SoCs, as used on Pixel phones. Among other features, CPM manages most of
> the power domains on these SoCs. We talk to the CPM over a pair of
> mailboxes, and we hide many of these details beneath a
> cpm_send_message() API.
>
> Tensor SoCs consist of various regions called Subsystem Wrappers
> (SSWRP). SSWRPs and their sub-domains can be powered on and off by
> interfacing with the Local Power and Clock Manager (LPCM) associated
> with each SSWRP. Thus, the power-domain mapping tends to consist of a
> "LPCM ID" (the SSWRP) and a "subdomain ID", although the mappings are
> complicated enough we simply expose a single "power domain ID" in the
> device tree binding, and figure out the rest of the details by per-SoC
> tables.
>
> Most of the complexity in this driver is in the hardware tables, and the
> mappings between domains.
>
> Because it may be useful both for reviewers familiar with the downstream
> Linux support for these devices, or for future developers looking at
> adapting/improving/adding further features later on, it's worth noting
> some major deviations from the downstream drivers:
>
>  * Use auxiliary_bus. The whole CPM-interface structure was reworked for
>    upstream Linux, so rather than a bunch of DT nodes and platform
>    devices, most/all CPM services are simply instantiated as auxiliary
>    devices from the CPM driver, and share the same CPM DT node.
>
>  * As a corollary to the DT restructuring: we eliminate the use of
>    per-domain DT nodes. Downstream DTs would describe each power domain
>    as its own node (with #power-domain-cells =3D <0>), and a variety of
>    custom DT properties ("irq-safe", "always-on"). These are all encoded
>    in the driver's per-SoC tables instead, and devices simply use a
>    single cell (power domain ID) to refer to which domain they use.
>
>  * Use devm more heavily
>
>  * Drop 'no-auto-resume' feature. This was a Pixel optimization to avoid
>    excessive power-on latency during system resume. It required unsound
>    overrides to basic genpd functionality. I assume it should be
>    replaced by more aggressive use of direct-complete eventually.
>
>  * Drop CPM_LGA_LSIO_S_CLI_GPIO_IRQ_SAFE_ID,
>    CPM_LGA_LSIO_N_CLI_GPIO_IRQ_SAFE_ID, and
>    CPM_LGA_LSIO_E_CLI_GPIO_IRQ_SAFE_ID. They were not actually used
>    downstream.
>
>  * Drop debugfs test helpers
>
>  * Replace a downstream "GENPD_FLAG_ALWAYS_ON" (but only during system
>    suspend) feature with simply applying GENPD_FLAG_ACTIVE_WAKEUP to the
>    SSWRP_AOC domain. This domain is for an "Always On Compute" subsystem
>    on the SoC, but it also can be powered off temporarily for reset or
>    similar. Any drivers for this component should simply manage its
>    wakeup status properly, to ensure it stays "on" in the appropriate
>    system suspend states.
>
> Signed-off-by: Brian Norris <briannorris@chromium.org>
> ---
>
> Changes in v2:
>  * Move pmdomain per-SoC info from .h to .c file
>  * Remove custom pmdomain debugfs 'state' (get/set on/off) file
>  * Restructure pmdomain SoC tables for simplicity and readability
>  * adapt to cpm_* interface changes (devm_cpm_register_rx_callback(),
>    ...)
>
>  drivers/pmdomain/Kconfig                  |   1 +
>  drivers/pmdomain/Makefile                 |   1 +
>  drivers/pmdomain/google/Kconfig           |  14 +
>  drivers/pmdomain/google/Makefile          |   3 +
>  drivers/pmdomain/google/cpm-power-lga.c   | 365 +++++++++++++++++
>  drivers/pmdomain/google/cpm-power-trace.h |  80 ++++
>  drivers/pmdomain/google/cpm-power.c       | 458 ++++++++++++++++++++++
>  drivers/pmdomain/google/cpm-power.h       |  42 ++
>  8 files changed, 964 insertions(+)
>  create mode 100644 drivers/pmdomain/google/Kconfig
>  create mode 100644 drivers/pmdomain/google/Makefile
>  create mode 100644 drivers/pmdomain/google/cpm-power-lga.c
>  create mode 100644 drivers/pmdomain/google/cpm-power-trace.h
>  create mode 100644 drivers/pmdomain/google/cpm-power.c
>  create mode 100644 drivers/pmdomain/google/cpm-power.h
>
> diff --git a/drivers/pmdomain/Kconfig b/drivers/pmdomain/Kconfig
> index 5341dff669be..aeda621411df 100644
> --- a/drivers/pmdomain/Kconfig
> +++ b/drivers/pmdomain/Kconfig
> @@ -6,6 +6,7 @@ source "drivers/pmdomain/amlogic/Kconfig"
>  source "drivers/pmdomain/apple/Kconfig"
>  source "drivers/pmdomain/arm/Kconfig"
>  source "drivers/pmdomain/bcm/Kconfig"
> +source "drivers/pmdomain/google/Kconfig"
>  source "drivers/pmdomain/imx/Kconfig"
>  source "drivers/pmdomain/marvell/Kconfig"
>  source "drivers/pmdomain/mediatek/Kconfig"
> diff --git a/drivers/pmdomain/Makefile b/drivers/pmdomain/Makefile
> index d7aee13ae571..608555ba5990 100644
> --- a/drivers/pmdomain/Makefile
> +++ b/drivers/pmdomain/Makefile
> @@ -4,6 +4,7 @@ obj-y                                   +=3D amlogic/
>  obj-y                                  +=3D apple/
>  obj-y                                  +=3D arm/
>  obj-y                                  +=3D bcm/
> +obj-y                                  +=3D google/
>  obj-y                                  +=3D imx/
>  obj-y                                  +=3D marvell/
>  obj-y                                  +=3D mediatek/
> diff --git a/drivers/pmdomain/google/Kconfig b/drivers/pmdomain/google/Kc=
onfig
> new file mode 100644
> index 000000000000..e2a9bf0a7c82
> --- /dev/null
> +++ b/drivers/pmdomain/google/Kconfig
> @@ -0,0 +1,14 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +
> +config GOOGLE_CPM_POWER
> +       tristate "Google Tensor CPM power controller driver"
> +       depends on ARCH_GOOGLE || COMPILE_TEST
> +       depends on GOOGLE_CPM_MBA
> +       select PM_GENERIC_DOMAINS
> +       default ARCH_GOOGLE
> +       help
> +         This driver allows clients to power on/off power domains on Goo=
gle
> +         Tensor SoCs via the generic power domain framework. It uses SMC=
 or
> +         CPM mailbox array to request toggling the power domains.
> +
> +         Say Y or M here to support CPM power domains.
> diff --git a/drivers/pmdomain/google/Makefile b/drivers/pmdomain/google/M=
akefile
> new file mode 100644
> index 000000000000..5e6a0530122d
> --- /dev/null
> +++ b/drivers/pmdomain/google/Makefile
> @@ -0,0 +1,3 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +obj-$(CONFIG_GOOGLE_CPM_POWER) +=3D google-cpm-power.o
> +google-cpm-power-y :=3D cpm-power.o cpm-power-lga.o
> diff --git a/drivers/pmdomain/google/cpm-power-lga.c b/drivers/pmdomain/g=
oogle/cpm-power-lga.c
> new file mode 100644

[...]

> +static const struct cpm_power_domain_desc lga_pm_domains[] =3D {
> +       [PD_SSWRP_AOC] =3D {
> +               .name =3D "sswrp-aoc-pd",
> +               .type =3D CPM_PD_LPB,
> +               .lpb_id =3D LPB_ID_AOC,
> +               .flags =3D GENPD_FLAG_ACTIVE_WAKEUP,
> +               .on_at_init =3D true,
> +       },
> +       [PD_AOC_CORE] =3D {
> +               .name =3D "aoc-core-pd",
> +               .type =3D CPM_PD_LPCM,
> +               .lpcm_id =3D LPCM_GENPD_SSWRP_AOC,
> +               .subdomain_id =3D SUB_AOC_CORE,
> +               .on_at_init =3D true,
> +               .parent_id =3D PD_SSWRP_AOC,

I think it's better to model the PM domain hierarchy properly with
separate PM domains/genpds. Moreover, we have generic power domain DT
bindings to use to describe parent/childs domains, I think it would be
better to use them rather than hard coding them here.

Please see the power-domains-child-ids DT property along with the
genpd of helper function of_genpd_add_child_ids().

[...]

> diff --git a/drivers/pmdomain/google/cpm-power.c b/drivers/pmdomain/googl=
e/cpm-power.c
> new file mode 100644
> index 000000000000..e93013188aa2
> --- /dev/null
> +++ b/drivers/pmdomain/google/cpm-power.c
> @@ -0,0 +1,458 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*

[...]

Kind regards
Uffe

