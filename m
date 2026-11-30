Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A15A6606A335
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 16:15:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RgT+PvDr;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KKW7jnAB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dx/i7i5D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kierhYwIcIp6UQymJaFzR8xH3a6QXSfMHbayA6ZXvRQ=; b=RgT+PvDrwyRcrZ
	S4i2qvi9VlyilwoqObJOjJF58pIiXaRYiivggcXJWrzlHS5uhjZ1P0C86TwmBs0G5WmsDbd304xwo
	Hg1VD8RHXvCAGoI4MAg5CTPIePLQb5yCqmbA76pFyROFHp4pZ7GDhTi+5t7lIlO5spfZ9k/3qSoqr
	tiIlBVHGGQyko5G4hqWap+aeXyPjr3ywSHSVEklzuXk5g/D9eeKj3hQvjm8UutElhYdVJvXZtzScl
	yz/n5CNS+F9EKMpgVDMBuLezczrZgntfWe61oqjRDtD5iThocbGKR92MK7hdkZ6Z7niosecDVlROu
	e0sPC+taJMEBT8apAZhw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY42a-00000005Ei2-2ep1;
	Mon, 30 Nov 2026 16:15:44 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY42U-00000005Ehd-2l6D
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 16:15:43 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjrIQ4051659
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 16:15:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kierhYwIcIp6UQymJaFzR8xH3a6QXSfMHbayA6ZXvRQ=; b=KKW7jnAB2N6z00yu
	5gm7jzEj/jIHJv/xQzcz7UzxNjndZwJ6uC2Ei7/t7yrOisqf0Xg8Kp1Ehish18Ed
	YweMWczp3bNtt/BOjWzUzPq9+rfSK0yFSlAdxRqAb+yTci6SdLQPP4n1WDAXZVvN
	9Gai+nxmS2TGi7NbA2j/qrakx02v/kdobEY/1KvNAzCxA9JTQl0Zd9u79lUh/3Ga
	ALAkEb9lYvc8yE365apne5b9ScjU4DT10PTqXkxaRhIGzCY7GyZ102kb2NfmHXZv
	TLvNUJgagoLGU1BbwbGs7GL6tKBCJ0g9zfkDTYgbW52p6OkTPmqQkli58yOLB/dE
	6HXwAg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xyh7nn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 16:15:38 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so14427938a91.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 08:15:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796055338; cv=none;
        d=google.com; s=arc-20260327;
        b=iI+IUoTFeuv5orRwvNII0ULO1I371ImyEwUfuduUYXxaZGPrDX+ZyhnnIRZTL9gaPd
         ZpZh1YE+hEiouAIIHVJ6aQ3R39KDz6kxhMFClbiHAJ9KQHNndxQdPdfXyzqi3DSfxcDd
         UlzyMzR9mtmwhplPZaZcB7rDI4rZvijekg7l2TLhKqxk2Ou+ZvqRogLN2NgHNyTepHgt
         KlpwwMF2oSED2pztAuCUaAG7I1SRkS0GMH1t0d84Vq0s07DVFr5KmdKnCHuQLvGMeC6X
         gkQXo42q/bFbVXUIb0x/bCVES0cw7lNpT1Rp/4zFw+B/iEsuOAJ+sdUIcIOW4nRc19E4
         mJHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kierhYwIcIp6UQymJaFzR8xH3a6QXSfMHbayA6ZXvRQ=;
        fh=3a5lQBjyLUSTV9Jh6EXGmoaXLrh3IoxZv82/uHptD1U=;
        b=SgbEzS509gzLAh0xmjdN45yzg0TJubpT9v5TQowMFVZ8X0esk2YBuePdJritRenU4L
         1l9Bduxr0ApoL8WLZtzztyn26+jqaunZs7iOSD9+ARRK+sKnioH6xS8AEl+dR8sXMo12
         VxtMHF0GSEAWFkNIh41h8pisMV/3oUSHEPmgwYh3jspXrveSeRoBiDwxZka0wNiKvBc3
         yh/zlyQ8OJMSGRxHU/U20+ASe6QxeR5aQSHJT0oU02DRaQMH/aidf0/PKEUnYGLIH98Z
         HDJwqdbqssB0cYzWRV8Za8P95b0Ni0RPXy2B0tZeCh/J9pssA5R/vxKKA6mzeulmPkds
         OJKg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796055338; x=1796660138; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kierhYwIcIp6UQymJaFzR8xH3a6QXSfMHbayA6ZXvRQ=;
        b=dx/i7i5DPdMDIOHmFONK9UCU6m8vqGuyAmi//7W/Mfw1bILqdNyTGDwYt2Z2erBmMB
         fr3zEs0Mo18iASaSHU1IBumkrDMn8wr5YaC61NmiTQP8UIxcmM5TwZPMzY09dsdATaz0
         SYYreB1ez2YSlQWwWLiChai9vptT6ezfU3Fvo4aT7QnKMJ58jiqnDS2APHBtLmANsn8/
         CP6vgQxo4q3FpwgAGYNIxcLzLUNiveCYth5CFvvUXu+PQgR4baxlOaO/H0uLMuS/Fmt4
         I92FWdUQuwJlkSWdlKIvALsR/I+Fud1B3K8vFBYCJiInxbgm8ADKDFyueRJLTQrherIk
         xJWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055338; x=1796660138;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kierhYwIcIp6UQymJaFzR8xH3a6QXSfMHbayA6ZXvRQ=;
        b=MZw55BM/xbHtHneOmZ/GSHUV+OdB4/TfB+3WzYjl1f4MLNFqL6Vn3oMzQNCbrY3J/A
         9kHLWmiyLm92RqVLLhKy8UVXwzecmFD6DlZcKe2BGrt/P4Foa/+EeqxzU+UtIf7kabGv
         nXc89PT1bInVpSrrYDruE196ILkkgeAJd/PgJw+07KNy6mJI8fxdlqI7G9Obc9yaMCxZ
         y+ambcruv3woGfk/gn2uFXDpStxuYimpEpT6NGu6ryyzqS+GJxWRZeq4Q9DCZx5B/vkZ
         oaxieCk0B5R48kSfTyJi/QArbVS8DnEriKdtA8JZVZVZAEqRVXAQf72wy5UrKXPKvVaQ
         ot3w==
X-Forwarded-Encrypted: i=1; AL+hErHHtvQ1ienvLt0ysbL3ip2g1yjaO+vyqzIJli5SCvjFW+TFX+9lmORcO0c2ZP0x5Q7Hx+RNjvQnjG7eyf1cpxLn@lists.infradead.org
X-Gm-Message-State: APuU4Z8YJafL4sU8G7KVYry6osGMaXrQkddkig6ODEBI1JhXP9PGfIq1
	dZXQSZQxxZEWsIejqL+3kzAuBvjvGjmXT9ZLcMJ0WTYG5p9uiFoPVQoGPGrNIIVYo9Xdph+MBNH
	sf+dK/lAMdoQxoIMVYL377daCEYrAr16/Z5Mbft1k0hlcOpSr+86PWyDxgMH33S/9/UAdXxz/7H
	rRSR8uKC1CEkadhV87IxkwS7TWcrpIKwTbrSsbcK0SEMJvjPoaWsoN
X-Gm-Gg: AZFdTZcHcrq3tKvTjr6GwuNizdJynipRysNt4YbJ74dgubJlfEHi740vyF5pz0Pu6XP
	aA9mnAPr6oPwWlEh0mmItIL057KlSmM2szgRDRnUYUqGGgZQa8/8+zSJsq88dxORduK2/ttSna8
	XTGXH9Y0v2tyJg4Fpt5rsn6tpCBbDNO8sxd3XfE9lClMMkWQA3ZFbyjlvvtg==
X-Received: by 2002:a17:90a:e705:b0:3a0:9640:803a with SMTP id 98e67ed59e1d1-3b41c7e118emr34085831a91.5.1796055337504;
        Mon, 30 Nov 2026 08:15:37 -0800 (PST)
X-Received: by 2002:a17:90a:e705:b0:3a0:9640:803a with SMTP id
 98e67ed59e1d1-3b41c7e118emr34085797a91.5.1796055336826; Mon, 30 Nov 2026
 08:15:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261117020751.20250-1-luoyifan@cmss.chinamobile.com>
In-Reply-To: <20261117020751.20250-1-luoyifan@cmss.chinamobile.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:15:24 +0100
X-Gm-Features: Aa3M54pIUcM_5APtmxB0VECFKAKwWhETml0rxmzGk3ZJikCjNj2DwOjBv2I56r4
Message-ID: <CAPx+jO-_c8U_VME7abFYro7h_mVQkt_k1JXf+ocbkhuv+WRo0g@mail.gmail.com>
Subject: Re: [PATCH] mmc: mmci: handle clk_prepare_enable() failure on runtime resume
To: Luo Yifan <luoyifan@cmss.chinamobile.com>
Cc: Russell King <linux@armlinux.org.uk>, linux-mmc@vger.kernel.org,
        Ulf Hansson <ulfh@kernel.org>, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX9ogfm63Rgte1
 ZlpVuN73+ugEzO8XDgpw4KBdt27HUmSzd9Gc7MRQxdIRRR1RG/nfIvmknJXCj/Tc9fmuALcJr5e
 2VukwBoTKnrlrwL8Xanq3W+8zfFg7c2Iksfl2PG6JRa2gvcFEHvk5A9qtEiS7tVg/zLWR7bwwRD
 4YG/tLzIy5bQk+uDG/EAz76DhtB8vVXp4l8eKtY1PoJnopCQspPiscQPMr/iP3yUU0eS8rykHQq
 FXapVXXng0ZodA4PyGZ2PdbVoiGK5EDXnejWTKeKRU7oq426ZgMSbLOO5kIjZzHLQ5NdURozZeD
 ud9DybmbjsZhFxQlrdYAvr1Px+HY+vUJw7ZwLuw2JTUOs7brvI5x4cmyW+O/4xij7AhGaPZd4F5
 paGJ6Kbtpx3i8KhPxohWT+08XpOuJgE7ycmK7WLbSxTITxN9YyP7ciyY4gRuCYkXDf9xhCVVM4I
 z2gb4Z7O7pi8eculPDw==
X-Proofpoint-ORIG-GUID: IZRmALfypNmn1-7z2iSI2Y16kdNgxRRB
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0da12a cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=R5C9hjxsAAAA:8 a=ELVfnqcCVIcjofMVUC8A:9
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX3+TrbIMrOfPf
 y5EgAR9+gEcrzigGWX/2yGW08tFS3GAF6cvN4wEWaHmIR+p8EUYJt7P/Fjzfg6ilXjc1dD/Ac0G
 aFFRS6PU6PqSbxd+S7Vb8syzj4/pku8=
X-Proofpoint-GUID: IZRmALfypNmn1-7z2iSI2Y16kdNgxRRB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300064
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_081538_723598_6DC769C8 
X-CRM114-Status: GOOD (  24.04  )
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

On Tue, Nov 17, 2026 at 3:07=E2=80=AFAM Luo Yifan <luoyifan@cmss.chinamobil=
e.com> wrote:
>
> mmci_runtime_resume() ignores the return value of clk_prepare_enable()
> and then calls mmci_restore(), which writes to the controller registers.
> If the clock cannot be enabled, the restore runs with the clock off and
> the PM core never learns that the resume failed.
>
> Return the error before touching the controller.
>
> Signed-off-by: Luo Yifan <luoyifan@cmss.chinamobile.com>

Applied for next, thanks!

Kind regards
Uffe


> ---
>  drivers/mmc/host/mmci.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/mmc/host/mmci.c b/drivers/mmc/host/mmci.c
> index f5ee793dda..16c8cf57fd 100644
> --- a/drivers/mmc/host/mmci.c
> +++ b/drivers/mmc/host/mmci.c
> @@ -2578,7 +2578,12 @@ static int mmci_runtime_resume(struct device *dev)
>
>         if (mmc) {
>                 struct mmci_host *host =3D mmc_priv(mmc);
> -               clk_prepare_enable(host->clk);
> +               int ret;
> +
> +               ret =3D clk_prepare_enable(host->clk);
> +               if (ret)
> +                       return ret;
> +
>                 mmci_restore(host);
>                 pinctrl_select_default_state(dev);
>         }
> --
> 2.24.4
>
>
>

