Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C699606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 18:00:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BFds50Ux;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hh6OteUp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BAM71Td6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bpvjyV6h4nABOdnX5JL/Z1xwhN/UgCKLhIWA4bIuS5E=; b=BFds50UxNoTzCE
	ZppYMkxzlT60WRJiXDQvNWF2KAGAN60BsWqyeKbbxcZa0fVkI3tQtYyU8DdaWfKn+l0jq0tyIL/gP
	aziIaOZyIE4wEyZHjjhK+AgrunOw2iQqPAO6GG8ni9AGN+NRYBZWL/dWJT2iVcVSz3ZSPq5le4+5C
	nsnFBYClxWOKZU7y9FYlR+wtE7PRpTTjrUBvqe9VUqLFykou6g903caOCh8Xx10if7XGnLEDAUCZk
	jW9O+PK3WJEdn1Xh1NiWjD3wyyQGxqDAYhqop5glaoxlC4OC1HxLnl0c6lHIxMt5vh0hBRjheuvA6
	iqGzjzIi6qDWl78PNuGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiRT-0000000GCz0-0ikm;
	Thu, 10 Dec 2026 18:00:31 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiRM-0000000GCvC-1yg9
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 18:00:26 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAFr0S22397330
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 18:00:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bpvjyV6h4nABOdnX5JL/Z1xwhN/UgCKLhIWA4bIuS5E=; b=Hh6OteUpkK2J+PN2
	97wcRKyxjs7ZM9/z+WTTK82+B1+ty1pzQG3Qheul0j0TN3PmbfbVZVsMUPl5mrGP
	GuRpnoXoPTbqKi30o5HyRDsEaIs+BZZ+qGIMykiVlDrDF3HYCRxzEwBU/zc13BpN
	8DqtLC+Es5XapN2W4bAG4SXdPrHCH9S3XdF3tFuvV+t6xvUuZDS66XgLDB/SkpIb
	6M8p7xzzmNsAqydo864bXZBtLf1qirx/Z3GTLvVo0X2t3UJ2DfLt4HG19WV05ag5
	2oqVYYlx73bR/L2dz7ozqLkLZDc+bY8QLbflOQL9u0BF+6o5RvvWYszdR9i+3Vhu
	lCvnyw==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2nbc15-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 18:00:23 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdd97f89731so80887a12.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 10:00:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925623; cv=none;
        d=google.com; s=arc-20260327;
        b=j+PcMR+Kck0W7nYkThYoztlgSeTnYSsPmMLosmZLwKUctutEdiy4QjTorJsaoQgPOO
         L0+EGk/1IAqnFheiWJspUxyYEgj5Nr2hUSW8pVxe5vQt8gI7j9w8cGLpz4k/+PKiytrv
         J8YrW+p7VNlFCijXjGwKthf3/XLwHA2WOSbu9OyVbhqWJv5dc3DChqkx/8Azr1w71xeL
         jOkSLJvktFG5ca28HzzGbTm2ksKMWPbtuEkOYYgAoZ+zqODaPNLIlLQ4XlsUohIE/RxA
         mZj+bDQiiIVJ2lO5i1IxyF+RohAT/9sZowyi0XwmIp1JBWM9nj6sDIUMQWwxI6MW+gOx
         YtCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bpvjyV6h4nABOdnX5JL/Z1xwhN/UgCKLhIWA4bIuS5E=;
        fh=xGudq/WUa5pGP5OyL3PAo66dKgKDpF2GQ1JI4g8D3SY=;
        b=WOFv+eQ5VlGzZg5sXot1nCCLxNK06BjnhJDam0zzOSQ716rE0n4JWADeU7IB3O1Utw
         ydGsVRYycpoUeGgstI0aVUWbDK3uYw8WQE9nSnKJ8EPksQyxlZC4XOGRPxFGZ4qKGFG+
         q/SNEOb9sV3/1YSh2okQMiAMp3o7cA31xoUG1JtJhFMntx30ANT7VuZDQayCJ0bgyuFe
         dRBFrJxrBdueMnAUewdcI7Dwigvv/bkZx4rEGdies4dqzh8PyvU9hVuuchUT2TwA28jA
         /CRZRJeg3fC6A3bz8RSGo7A4G/iF6LbBHxtuPKpaQaAmKIgBmOcqIaxlHPK6DFBMdcMk
         6iEg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925623; x=1797530423; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bpvjyV6h4nABOdnX5JL/Z1xwhN/UgCKLhIWA4bIuS5E=;
        b=BAM71Td6642Bc8P8uFWqhHArQKlVfGBlcu+HiofSWUVWA3f7rJV10lG0o3ce25sSBE
         KoDwXKsaMcgLahNpVevnA/fYW+RmHj0dCFn9u7gyJFsu64dVbXPbP3Ww4IZwj5DLKGQm
         Ofmw1cyQWY6LbIsNuGrVrWpDOv0VbGOXUrA3gWpkvk1wWL7WtQFEQ6vGu5AiIwgEt8Dt
         DoYMzwj1O9waksJIUwQkr1Llr38qbqtC2DImA584pDtD5HAatrrbN2X+++5EkKKvBRiE
         +GXDrJRzTIDJiuXDrxjqfRK7PcLriBfAEtvAR6K4rU2FqLyx41Ag5uNi37sq8LaHaRTU
         c4Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925623; x=1797530423;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bpvjyV6h4nABOdnX5JL/Z1xwhN/UgCKLhIWA4bIuS5E=;
        b=FrmYzK5YdvvMIp7d7DzDr6rGTujMeuO05JD2ou4w29Y5yMcqmfC2WRvVzz01CvloOS
         vYqRTsRxsW9/PVX+L9HnhPx3pkefz+Q72egRSY3cKPrAFJMLDAXGYxoGOEPyGMcN0+An
         kHtenVnWCCK4mYCMKfOb/sI/n9oHgDudi3xYOt6s17oOSPHjvE+04ifT9Gf/2VBF4FZS
         iyilIjqF1jgLu7Wwlr6QPhXqkLCn9FFNBwEGqr5TDSZ87+Vqce9z20+cBhfYIyvlvOhg
         3FEMHEWGDFvCxSGu6KV6ukbT3hShtMWpy0/bR1K2oQF8madakRDpakPeANZwAMdBOLT/
         b8OA==
X-Forwarded-Encrypted: i=1; AL+hErEAQ5cyZnuelsBRxONvaK7nIsHXwAtVFiHqpRlQFlZfRBmrB/Ze0JaHlwNaWY8SsZ071KLz3o+Zj+24peLrUOjs@lists.infradead.org
X-Gm-Message-State: AB4q+uEHOYKSyhawMNXaVHfZhvEx9myjw5KvdX5t3SkzUeznHkEtWwr9
	LZabia/lqqSF2kZXZr2sQ7o9Mq3gSeWaOIXf1rpxD8RGljF5GiKJuYI44Fpnh21dFbul+YSZjWJ
	g6VwvxNKmQbYp0TYa2HSXa9NA+YO4kW1MBtlRrh+g3UaXI3i4/bVxg+HZ9s4HaniauSa23GAV9l
	iEPB5zZEcX7vcQrSkFWNz0c37S7nvWJQPnaRyh0fzLfBWY0eFiCFe5
X-Gm-Gg: AZFdTZf/hVllCNsusqCRttmtwhGTY2V/Tn4+NPNis/V98B8REmAQ0+w9Ga1HFbE3wM5
	sRW0/Q5KSP9+HzPNX5Fmf1rcYidwTf0N6O56TsRyMJZTO9SCJTVqAfCwG5HEhRVBqSWwvWt3Z05
	pXoj0Z18V3LxHVCtCQRzfwl19OXUPQvKMKTpBLXSLw/Ak2gDQySnurvpxGIQ==
X-Received: by 2002:a17:90b:50:b0:3ac:9ad9:6afe with SMTP id 98e67ed59e1d1-3b89d056cdfmr1972360a91.39.1796925623094;
        Thu, 10 Dec 2026 10:00:23 -0800 (PST)
X-Received: by 2002:a17:90b:50:b0:3ac:9ad9:6afe with SMTP id
 98e67ed59e1d1-3b89d056cdfmr1972301a91.39.1796925621675; Thu, 10 Dec 2026
 10:00:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261126-pmdomain-rockchip-v4-1-c793cbec970a@gmail.com>
In-Reply-To: <20261126-pmdomain-rockchip-v4-1-c793cbec970a@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:00:09 +0100
X-Gm-Features: Aa3M54oY3G4aqrg2Dr39BpULJwJ2z3Gu6ikyOns3445SSZkHQrrHFSwR2fr-838
Message-ID: <CAPx+jO_WYCfODxTDoyHaQ5SA6uYsWMdraa54TN9Yge4gvFAyjA@mail.gmail.com>
Subject: Re: [PATCH v4] pmdomain: rockchip: remove subdomain links before the
 domains on error
To: aiyengar1990@gmail.com
Cc: Ulf Hansson <ulfh@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        Shawn Lin <shawn.lin@rock-chips.com>,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        Kevin Hilman <khilman@linaro.org>, Caesar Wang <wxt@rock-chips.com>,
        Elaine Zhang <zhangqing@rock-chips.com>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
        Yao Zi <me@ziyao.cc>, Igor Pecovnik <igor@armbian.com>,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX9KHCesg2A9Ou
 4gASDLHgd4tsLHlBfWBd7O+6ONcjS1bFlMKOxPNSfrhVvn8tt+y9RDRSp1gLDL5cL4Yybk0Pi7I
 Lt5sJmU7mB4WBagXX95hKKyMm2+1Q1dJHkqT0rwNU1sHP/1nqMbmElj2OqOHMIYInKhXlnV5qWe
 E20OJUvzxx42o4VUcDVBscLxJK9vd+FlOFA8DIBwnXXtqmGSxcEkWhScRsEQ4Z5tHfR2jSdpxSF
 Y0oagAoXIBfm2Uou9tf6nDoxUB39tnvSlS09gqcIrHSCE16ujI26CTCqBLaaNQmsFCVlAj3qenG
 fpalt2RLZjWYGBRl0vG9c0X4BE+UATMzK+y0YAmebp+pgkLvGkj17R/aSxTYMscDvj3IGSzpjIj
 CblizRRiSy4tM7iY802nMMTTHS7o8Ae/Vh/aQpdlm7xcud0W5ur4OMEHwA5SaIzc8gTjTWRrv0y
 +TjnONno2jvp1wGQmzg==
X-Proofpoint-ORIG-GUID: MeIGfrxZ27Xb-5mebO4hOG1zevGHu1Vr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX9XjmVsEAVmKs
 uFZuuLmKlH1TJjsOlyKnrFbG4JfvX10IU3KSDg1cSIGCqt1h44u+xJBG/J0S+GgaHpwhcpy+43m
 1NIZ1xfRvpuhZiGz9kbqvoY40QW/L98=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1ae8b7 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=bC-a23v3AAAA:8 a=pGLkceISAAAA:8 a=VwQbUJbxAAAA:8
 a=AoSjsy3fDKdT2xN3wboA:9 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: MeIGfrxZ27Xb-5mebO4hOG1zevGHu1Vr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_100024_513754_674F6F4D 
X-CRM114-Status: GOOD (  32.85  )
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

On Thu, Nov 26, 2026 at 11:01=E2=80=AFAM Arun Iyengar via B4 Relay
<devnull+aiyengar1990.gmail.com@kernel.org> wrote:
>
> From: Arun Iyengar <aiyengar1990@gmail.com>
>
> When probe fails after some domains were registered, the cleanup calls
> pm_genpd_remove() in domain id order. That fails with -EBUSY for every
> domain that is still a parent. Reversing the order does not help: on
> RK3588 RKVDEC0/1 have a parent with a lower and one with a higher id.
> devm then frees those domains while they are still on gpd_list.
>
> Remove the parent/child links first, depth first over the DT nodes.
>
> Fixes: 79d12b7a7f22 ("soc: rockchip: power-domain: use pm_genpd_remove in=
 error cleanup")
> Cc: stable@vger.kernel.org
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>

Applied for fixes, thanks!

Kind regards
Uffe



> ---
> Tested as v1 (same code) on an Orange Pi 5 (RK3588S), v7.3 based
> kernel, with a test device tree that makes the PD_FEC clock appear late:
> no freed domain left on gpd_list, and the controller binds later with
> all 26 domains. The rebase is build-tested only.
>
> Developed with Claude (Anthropic), which wrote the code and the commit
> messages. I reviewed every change.
> ---
> Changes in v4:
> - Rebased on the pmdomain fixes branch
> - Fix only; the pm_qos error code and dev_err_probe() changes go to next
>   separately
> - Dropped "don't report probe deferral as an error": Yao Zi's patch in
>   next covers part of it, the cleanup series the rest
> - Link to v3: https://patch.msgid.link/20261113-pmdomain-rockchip-v3-0-b7=
039ca30b87@gmail.com
> ---
>  drivers/pmdomain/rockchip/pm-domains.c | 33 ++++++++++++++++++++++++++++=
+++++
>  1 file changed, 33 insertions(+)
>
> diff --git a/drivers/pmdomain/rockchip/pm-domains.c b/drivers/pmdomain/ro=
ckchip/pm-domains.c
> index 563614a7bf66..81a9163b43cc 100644
> --- a/drivers/pmdomain/rockchip/pm-domains.c
> +++ b/drivers/pmdomain/rockchip/pm-domains.c
> @@ -993,12 +993,45 @@ static void rockchip_pm_remove_one_domain(struct ro=
ckchip_pm_domain *pd)
>         /* devm will free our memory */
>  }
>
> +static struct generic_pm_domain *
> +rockchip_pm_node_to_genpd(struct rockchip_pmu *pmu, struct device_node *=
node)
> +{
> +       u32 id;
> +
> +       if (of_property_read_u32(node, "reg", &id) ||
> +           id >=3D pmu->genpd_data.num_domains)
> +               return NULL;
> +
> +       return pmu->genpd_data.domains[id];
> +}
> +
> +/* Remove the links depth first, so each child has no subdomains left. *=
/
> +static void rockchip_pm_remove_subdomains(struct rockchip_pmu *pmu,
> +                                         struct device_node *parent)
> +{
> +       struct generic_pm_domain *parent_domain, *child_domain;
> +
> +       parent_domain =3D rockchip_pm_node_to_genpd(pmu, parent);
> +
> +       for_each_child_of_node_scoped(parent, np) {
> +               rockchip_pm_remove_subdomains(pmu, np);
> +
> +               child_domain =3D rockchip_pm_node_to_genpd(pmu, np);
> +               if (parent_domain && child_domain)
> +                       pm_genpd_remove_subdomain(parent_domain, child_do=
main);
> +       }
> +}
> +
>  static void rockchip_pm_domain_cleanup(struct rockchip_pmu *pmu)
>  {
>         struct generic_pm_domain *genpd;
>         struct rockchip_pm_domain *pd;
>         int i;
>
> +       /* pm_genpd_remove() refuses a domain that still has subdomains *=
/
> +       for_each_available_child_of_node_scoped(pmu->dev->of_node, np)
> +               rockchip_pm_remove_subdomains(pmu, np);
> +
>         for (i =3D 0; i < pmu->genpd_data.num_domains; i++) {
>                 genpd =3D pmu->genpd_data.domains[i];
>                 if (genpd) {
>
> ---
> base-commit: faa6cd23f6269990b09ec63849239aae5cdb238b
> change-id: 20261110-pmdomain-rockchip-3497a2e7fdf5
>
> Best regards,
> --
> Arun Iyengar <aiyengar1990@gmail.com>
>
>

