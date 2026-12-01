Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F6F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 10:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Lj5pqjTI;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ae74F0IU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NNkz02a3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KT5QDsBFDmKHd2GMLPLr2UvyvFj5z29OKczGhSIgZkw=; b=Lj5pqjTIATshBx
	wNLLrSymk+9FVSJTlsmledwuJRQEGBrF5PBtMVnKzxD77COcNrXQYpSeZHQnOXntmD8RDuKdUvLMf
	tQKfYGEGZsz7tj1UFKelN4mB/FVEabGKJkt+uFdt2POpnGowytjyHDU/2Co/yZb6taT4pQRSXiWhH
	ANA8z98EIFG43SSAmPHJjzP7COJMB/ob2DbuDr+h78mTKtjl4B9nbIt6RCYC5wR/dAkzYh005P2n5
	/2y87yOIF8XyLIjSZPXiZPlsoSHwmPrnuul8CCmQWVXWAQEnE3cAJuHwCpwc/cEJnDkicE7sgq4KM
	KCKHFwakgoNBcQg1OFGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKkG-00000007Ike-3yhp;
	Tue, 01 Dec 2026 10:05:56 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKkE-00000007Ik4-23Wu
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 10:05:55 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B19ShIF4157282
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 10:05:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KT5QDsBFDmKHd2GMLPLr2UvyvFj5z29OKczGhSIgZkw=; b=ae74F0IU0GMJsShd
	Td/RcFX49WcSvOD2UKlWk82xO28G8ogWu/s4zA99tWy/K59YlO+V2yCgHj4RiK+u
	zgleeh7nVyox4SjjQRmv/nJ5uwFR+EPSslsDNiHjeezH99i/uFeugjRDXBEg3N5/
	FDZuK5CBEN4lnk4PZjF3aUgsnLBFRJ82Eikx+mQPP0cC/+4tbHLlJNk3qKOucExc
	f5iCN5334Su7JEtGGp/gpJy6v1uZhCB1bYaefWogroFVNeZ4NYhvL+iy+Ezj5doX
	r8PGnruSNuWd0+IItVyTxujM+LIaYd8AaPCAV/BsCmQ/18VjvX7L7OxzXECJWaX7
	np7Lyw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts1eqd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 10:05:53 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3ae19907a31so11453404a91.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 02:05:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796119553; cv=none;
        d=google.com; s=arc-20260327;
        b=ZAQ04Xx3L8zmi07Wo34CX57iWZgYqbDciIozBBEtylilCq0tPhEv7VzahL5CBgYYY9
         DDGkms+t/ulMZySEPsV+Qo1SKoFBNPrC38flRJevZF9ZavBS70sz3V7z+j17xV5nDNKY
         rANsCgYoeZRgeq+ohhdXnMGTjCF+IiQm2QUWEW8sRXiS8U3H2xmM2E9QOAxFddPPCUTo
         oCTzlIfKTxYvu+5EBsnqnkLZpJB8HxD158q9OhmKP7DfGfEMpmt5khJvXL6mWlQo+1Jg
         PGsRk52su4l99qL/2ulAVp9W+5c3I5Zt1YuR3we+KXS2O24PDERx+aW90Cz0+aW/s8GT
         pf1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KT5QDsBFDmKHd2GMLPLr2UvyvFj5z29OKczGhSIgZkw=;
        fh=e/yIvF6uyq5ruI12e4+PF1uX/uDRSHwIu9juMjSEF6w=;
        b=MMYtOgqUVqHwTScHpKv5k3MZIOemsym9XSG1Q1hu88a6is95ZKpc1IDSbSuxAuaQIO
         Mc001PFfYGI+rrveHpnVjgiOL3mGlW8HP5YH2sQz8wZ4l+FSZ/37qYROOofnzpvPkEHE
         xWsB05UKwrKmlCF+ewMgRITmDfEEEi7V6q/SlDF0QVULOv9VfKEI3dVDhAVklPPyeK0j
         Ymzp46JcZGd7JPsueXeAPCEF2ereZB3NJ55WpxvDVbIsO+Wo1TVN6tci9fU/Z1/sYA6F
         gwKDF2bdjeiLoXGRS9Mrb1R2E32+PEaVuTiPUpd8uaj7dB5fKjQT73h1CFLfu375viI5
         zGNw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796119553; x=1796724353; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KT5QDsBFDmKHd2GMLPLr2UvyvFj5z29OKczGhSIgZkw=;
        b=NNkz02a3b89Tf9mJXGkjqq+LhJRME+WV0gjz/FXbH2NHHfTaRpzmvdYXO2MV2Y+zxU
         JO0pMXUCEpRVJui313fgKf3R83ci0k9sciewFu2YUnuIVe2P7oJr9cqVOiF28IhJ7gbm
         D3j92Bsb5RADLzmb0Gmwt/XOj7QweKhx7NDMXAYaKDF0crE877dFFfLgiuyAqivACMEY
         egbHG2lxhnep4DpLBS9uKPoOUM6872beNuKbtw3kVwCU4pv9Y0cr+grILKnfsnrpBraF
         aoBZxp22OzsyBr6jtOclGXEvWmMq4lVHvR4Ukrjj3hzUf+TZ/kFgGO3+++CZH+vkWsS6
         L5Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796119553; x=1796724353;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KT5QDsBFDmKHd2GMLPLr2UvyvFj5z29OKczGhSIgZkw=;
        b=TWaACSCYdOlh4jl6xuxo+w/qGOaAxYCVctVPgegaO/wwdbP5fLb/FmNFdUi1rUYdzx
         LfdHGTFic08rOhabsGUOnjQeConMML9pGiICGv1gA+RqfgtKh5pVqk8K7RLttKCo3WGL
         iUXGXGF0fY/LdB/v9NYO7siCsRW3NG8H4qtIgqcFEgI9TkhqfosVZ3xMLgeYxjuftlW0
         kDr+RTbW5+UmPsl6LVT6f+l8BacKScvb2CpmTqiadxqhZpT2fXynkOOL4hHMKRQnlVEE
         NL8vP3EYIprYGZgLAHG9EU9ZYTdPcP4eCqSuY2zALVeFgFd22i8J4FiCA64v1XWOrN88
         qJ+Q==
X-Forwarded-Encrypted: i=1; AL+hErENytVZTsWKviMUzsvDZTHx4RrtqICoxZ3sTM9Dpm8qq2dVmnNL/hlAATAubtcJEGBdZN6rcGP8rMJ8kzU/l5Zk@lists.infradead.org
X-Gm-Message-State: APuU4Z8Sbj/8jG3OyNbniNw0GLba9BbMyxMGhIxRjDkljxOV8R1pcqfM
	6rM4GAP7leOonVMh/UHODNhxo5Wd++7+S1VuLkU5A9kVMVa82GS9yOPQyQeszqzfU51gyvKDwqW
	m1tpr+m2LUpVqNI113ZShqNMPjmHGfLj1eMNsyASf0PcYOLB5mdVdk9J/d87ThE1BEeLFF7+eQ7
	B2zyB7xoUeZaCBZVWaVD49Rsc6vnCQwlLRU4VBcUdFDiRJF5X2zx0q+gd1LPlB
X-Gm-Gg: AZFdTZdjAM54vz9K50zGEy3hbHCxOhfL3b+2iVMH1WTaRgR5ZmcsGJX4SGxhUDowfAU
	8cjI6jv8akxNQkrejknszt1HaECQAhv0cRpuVUS1ZzO2kyjSiUhd2pFUpHEdjwhRrg7Dw9hKmjJ
	D5BRO00QMghourXYcMbZSeLh1cA8uyPtnq2qhkptSbRjuV87Elu5TQolul/A==
X-Received: by 2002:a17:90b:4a4f:b0:3a0:cca0:4a8c with SMTP id 98e67ed59e1d1-3b41c8e0c68mr25156812a91.7.1796119552952;
        Tue, 01 Dec 2026 02:05:52 -0800 (PST)
X-Received: by 2002:a17:90b:4a4f:b0:3a0:cca0:4a8c with SMTP id
 98e67ed59e1d1-3b41c8e0c68mr25156795a91.7.1796119552468; Tue, 01 Dec 2026
 02:05:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127181958.113639-1-patrick.delaunay@foss.st.com> <20261127191823.v2.1.If3d55e03486413ca40ac73f9bf07046e76a00f0a@changeid>
In-Reply-To: <20261127191823.v2.1.If3d55e03486413ca40ac73f9bf07046e76a00f0a@changeid>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 11:05:40 +0100
X-Gm-Features: Aa3M54ouNjmFGwqbr-il9mQFyUpzEfm7rSpJHoAxgr5h3UgKvyXdEYu8F5MvuDg
Message-ID: <CAPx+jO-=eRP0EpVMSEoNchh6mTOXSb+jdAN4Obm2cmDO_VAQ=A@mail.gmail.com>
Subject: Re: [PATCH v2 1/7] dt-bindings: power: st: add STM32MP PM domain
To: Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0MCBTYWx0ZWRfX0OxtBDvCyX9Q
 mZIAZHsbxdr1cNxiJKWi26dAtOiOD/BcBNmZCgBVYsf473knjkFZb7vvh46zuMwrelQZX8i/Mdg
 J2zvWq7jI8S//mtgOKLIDaEPTSk1ykvbSS+bvPZvNh9tWFZxTV4tXPYEP1Srz3b/haSEV/G4y1K
 expLEpx8DqwJWTHNwUvFfCoq9TOoJWj0o/4BofR3A0/VHYbIdTA3Jc4q5a5/tB0dw3i+vOOaUeM
 99MivEjYGVRgNorPeieYU739Wu9NzaXeF48ZNRyBHIyh9xAvX1+Je3fzfHsjaqklsFRMyfiMeA1
 ED5z/jLTCB0p6I/Fjyuv56TCFI2swBD8H7AygttyC4H77WaN1ADNNeK8wkZaxm3KI6NZ0FKrpME
 mhF//9zi/apc1LXQxeDxgBk2fGpB3kxLLajQAT5AO8EC3S88qwggTQA+UwJZxtGebNzeeJf1VnH
 S3Upvc3NkbYG7b5AC2w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0MCBTYWx0ZWRfXybRcfKywPsLT
 Sb5ARZvm3v7orv2g/k86KzsgnTPj2mccjIGfH7VwcfqV7+Wu+0RjhBbTfhnWRQF9luS805kl5OT
 Npf3k66qjDpz5eKpGPWjPk5uA62c9no=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0e9c01 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=gEfo2CItAAAA:8 a=8b9GpE9nAAAA:8
 a=AigpRn4E1MYvACxCfkoA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
 a=sptkURWiP4Gy88Gu7hUp:22 a=T3LWEMljR5ZiDmsYVIUa:22
X-Proofpoint-ORIG-GUID: pm5CiC9goh1OwAOQvtIcJcGnC4Yw-hd5
X-Proofpoint-GUID: pm5CiC9goh1OwAOQvtIcJcGnC4Yw-hd5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010040
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_020554_534675_B714FC03 
X-CRM114-Status: GOOD (  24.69  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 7:20=E2=80=AFPM Patrick Delaunay
<patrick.delaunay@foss.st.com> wrote:
>
> Document the STM32MP D1 functional-dependency power domain.
>
> Some peripherals assigned to CPU1 rely on RCC clocks that are available
> only while the Cortex-A35 cluster is active. Model this dependency as
> a child of the PSCI cluster domain, which represents the PWR CPU domain
> powered from VDD_CPU.
>
> The D1 domain does not control a separate power switch. Device wakeup
> routing is handled separately through EXTI1 and the retention power
> domain.
>
> Signed-off-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

For the record, this looks good to me. Let's see what the DT maintainers th=
ink.

Kind regards
Uffe

> ---
>
> Changes in v2:
> - update commit message
> - update binding description
> - move additionalProperties after required
> - rename "power-domain-d1" to generic name "power-controller"
> - remove "generic" in binding title
>
>  .../bindings/power/st,stm32mp-pm-domain.yaml  | 48 +++++++++++++++++++
>  1 file changed, 48 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/power/st,stm32mp-pm=
-domain.yaml
>
> diff --git a/Documentation/devicetree/bindings/power/st,stm32mp-pm-domain=
.yaml b/Documentation/devicetree/bindings/power/st,stm32mp-pm-domain.yaml
> new file mode 100644
> index 000000000000..b4118e1e5a38
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/power/st,stm32mp-pm-domain.yaml
> @@ -0,0 +1,48 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/power/st,stm32mp-pm-domain.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: STM32MP power domain
> +
> +maintainers:
> +  - Patrick Delaunay <patrick.delaunay@foss.st.com>
> +
> +allOf:
> +  - $ref: /schemas/power/power-domain.yaml#
> +
> +description: |
> +  The STM32MP SoCs contain a D1 domain for PWR and RCC, which defines th=
e
> +  devices assigned by RIFSC to CPU1, the Cortex A cluster powered by VDD=
_CPU.
> +  the devices in this domain are functional and clocked by RCC only when=
 the
> +  cluster domain is active, not in Idle state. The devices in this domai=
n are
> +  not powered by VDD_CPU and are wake-up capable in Stop1 low power mode=
s.
> +
> +  This power domain node represents this dependency (see PWR table
> +  "Functionalities depending on system operating mode").
> +
> +properties:
> +  compatible:
> +    const: st,stm32mp-pm-domain
> +
> +  '#power-domain-cells':
> +    const: 0
> +
> +  power-domains:
> +    maxItems: 1
> +
> +required:
> +  - compatible
> +  - '#power-domain-cells'
> +  - power-domains
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    power-controller {
> +      compatible =3D "st,stm32mp-pm-domain";
> +      #power-domain-cells =3D <0>;
> +      power-domains =3D <&cluster_pd>;
> +    };
> --
> 2.43.0
>

