Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12A38606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 18:01:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CJ/bcck3;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bbNqBHWy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UyJZH0BX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=v0oFcCtdsNbm1lD3JPHavTak4a8mc5cJeJk7RpikBHg=; b=CJ/bcck3/d/ZcZ
	8fUpXnmiCvTCxyk2WicVEzHAED6gbz6PWhD2HzOtsLVBnr60Qt06RWhMxxZW2fh1Bg1rkHH3Uyu2B
	fhr5gIE66BQ8IJ6SIfGxnwUTCjCv0YV33lYN7yyB1ESzrybptUvU99wF8uytudNZqot5UHj4RDV4r
	R/dysiOTw60JLaCb7yGQZoOYc8FF8n3VjWAnQCGARIoi6ah0kjoMh45iL+mcedSjm90bWV24zoAF/
	phrGYsa+dqTHwcTRD3Szp+UHCwLo79eKrwxVVea9OU4+16TY/UkForfcsh47VpMA8wIPfoAVzRuBF
	w76x8sPt4oUCkbksIY9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiRn-0000000GDDP-4BSP;
	Thu, 10 Dec 2026 18:00:52 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiRh-0000000GD84-3ZrS
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 18:00:47 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAFuMVQ2667656
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 18:00:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v0oFcCtdsNbm1lD3JPHavTak4a8mc5cJeJk7RpikBHg=; b=bbNqBHWy1Uvp2UjB
	GTxDznr+C1wDKqTNWZlfnbOaBOZVwpV4nt7OXxt9zHsx+DItL/RclVwsvQ/REUr0
	OkTd2R0r9ca1lwxzHRVx/y2hmn3J2kYlllvEIVb6o4EwQtGt5U5l9FYUqtLf+qdH
	wtRTPyqQmDnIHplIY4mglT/YdTfwfc004aQBTeVjdPN25Uinpy1CHBqxmuLvD3FE
	S/N1UTDm6ZC7er+flG4GTKFyibLBGyWRXRj/DvFYRMVD5RaWZteb53LrVc6SpS83
	QxU6k/r2+o4oJVXU6G/ZjxviFDvrb+wnAmC6DMMWtMAfJY8glDrZgV/Tkk9FOb8J
	Y48lNg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s26ap-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 18:00:45 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b890462b83so31863a91.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 10:00:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925644; cv=none;
        d=google.com; s=arc-20260327;
        b=FtlBlbQlCoYq+/lY32ZjJ+eQTnMHc81jpEIRpDROZoUoIoiJqfJTQjenatqQr+etLd
         cUrew2TxA+dXVpN7UnLrcTcJNp57BBXq03+Vjfl7oOHaJqOch2dtW/d3wOPhKrKN7eif
         2uFchBlsBoRFRVHv+YwXmLUicznteiP1jmxM3782IYwzSm6kNPUdv4LP0z/sIGvjRd41
         3WERBAFenJDlOzUewk7K7EvpAZzr4Gw2SX4SdCvjPquMNUTfbwli7nENmHaen7y0zXnl
         SMzypVg7zqY8wIsaypv0k9z3RrFLUlg74bGZFrG1DwITj3CWjedhp++cJtltTMf/X0ig
         hAXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=v0oFcCtdsNbm1lD3JPHavTak4a8mc5cJeJk7RpikBHg=;
        fh=w2nzgsmnPND0a2XfSz6SCAYUgIox8D/kUwM+4xl2ZnE=;
        b=abu0cNKj8XtT3d/fxJScfKYQUfiZOj6YlS02qpnBqwN1Vp2/EFRJgNLkGx9TxIzs3M
         3dpBEOqvmINpstBtQi7zAZorGXYGQqRoPcg9gPszIQsnfitjE/ZMJQsm5rha6o+Mrhs2
         qKRVp/j2r+Y0prX1X5D4Rb695rOUaEGFbyn3vgNi8i4ucmvWuHgSJrZZWUIxMrbNcqKP
         7bl8nvdPQnfvedkzlu9r83eUY+cruUhTSZz57ptiw4EKxEHORRsCaiaQalYaMTF0oSl6
         Iwv4VmHl9PQdyQjm18LuubdujlsygkT7mvYjGj/0MbWA0saS9DOR7FGFtO6pwPO+lIZn
         A2mw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925644; x=1797530444; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v0oFcCtdsNbm1lD3JPHavTak4a8mc5cJeJk7RpikBHg=;
        b=UyJZH0BXJmxDAr0AbQ4KZPXek1HenFDnMBuyVULsy05xbA9Qik3HFRX0V3a2QOMNFo
         cmYv/uHhNxCTTJPi5ehwcU/w710F+ibfbvVaEX9HB1b5A/YgqWQ7r22rfeUgQ8xGFK7g
         fvW6oEAQUaIT7MBGQJPE/uXS8roae6ydHoG6xklp3iQ6PSq4QPEgADIbh1e+P9glmVpv
         UrpzWNLTFpzbwBi7M1pP34/1Km5lk4Hqxg5AVGVVyomjC2ohODyvCbIuBqIoPGz2O2Ip
         ONtMZ7Kyjcu3gA3OHHXoVI5xRkU7Vb+CP6jCSNctYXwxVE2IU6L9UPftw4Z8BYMChZ/B
         LjsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925644; x=1797530444;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v0oFcCtdsNbm1lD3JPHavTak4a8mc5cJeJk7RpikBHg=;
        b=Wuu3crNpUezThr5pRDjL2JvQaa3pqQBMWUAC/24G8NR6mOZ927smUKGs5EAUQ6KIKi
         yDwm7Ttg2xIZkmw0H8C8ZShJhpMEbGTq8P/CZk1kF1KKPPYSQeQ85bpaKWDCNxOLAhv4
         28V8LLIU/pz9F72L+oWnKAB9jkdmWcIoDX56qZ6G1fJN/H3b3axmVRXaLDgoKnGQI9cF
         AtQoDS/fruPAYcnUfGSyoi8t+aofP+wV30hQThXWSOSQBWy8gnHOYRpmNTaD4BdX7j3f
         PLxpbGfSJLx6jwUbvfn0xYXaeoCUwU36IQC6VzFs5gGfZU5XeQ42gQO8ef6m5UDJHDY7
         chsw==
X-Forwarded-Encrypted: i=1; AL+hErHHuzL6rYiA2jlzTC6etwzxUeDmlo1KtWb9z9YQvXKlRz/crNpfo7eb78CbsYdeqvskGdPVRCUgWHKkfbvQ4t0a@lists.infradead.org
X-Gm-Message-State: AB4q+uEtDJ/rTeS6tTnyiKWcdlNQmfV9iA/CWWN/NZhPk4c97nenA1rO
	O4sAtiHtSqs2Msmglx3FIFWmL10fljYVpwYGOPXEM71CHTMDTQcuhq3+VDwVb5waRHNSZvj/YaC
	6vsUzggS5WQ9cSJ19iONmxqgqx7E7U3RKej2J70+E2bfKaoNt4h7cVZCnThCuiMxHGzQH+ChWG6
	sUteVml54lsS30cLvoJFH5hJ9LIcPpaD8hAKDyk/tydCxGpywNHOu0
X-Gm-Gg: AZFdTZdpdHoq/ce9HCD+QZuQNaO3DqgWmhpbZkaHMnv4i8ZDaKM1UEvqpsPNqws8Cmw
	mOWgnydw1jX0fuecV1l9A1yGeSRz16st5hUafd73kDQglJ+Fqz5sqq8M/UwjXBNuItM938+25Sn
	0qJOS1R2pwg2MnLStllU8ZIW4iDXdCEyGSOPl7KyxEveGMO7HtM4MJGhsocw==
X-Received: by 2002:a17:90a:2ca5:b0:3b8:95c9:c467 with SMTP id 98e67ed59e1d1-3b895c9c73cmr2880307a91.42.1796925644472;
        Thu, 10 Dec 2026 10:00:44 -0800 (PST)
X-Received: by 2002:a17:90a:2ca5:b0:3b8:95c9:c467 with SMTP id
 98e67ed59e1d1-3b895c9c73cmr2880270a91.42.1796925643713; Thu, 10 Dec 2026
 10:00:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261128110222.875356-1-202300460064@mail.sdu.edu.cn>
In-Reply-To: <20261128110222.875356-1-202300460064@mail.sdu.edu.cn>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:00:30 +0100
X-Gm-Features: Aa3M54pTUIDrOzAHBeVJ7VxA09vl_WDAfrJ3mYPP078HVNF1RoesPbg8NOE5zUk
Message-ID: <CAPx+jO9otLAbvSYUmAmVsCGLVQaNkqg0EBV8PHddxMdvm456tg@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: sunxi: Unregister D1 PPU domains on driver removal
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: ulfh@kernel.org, wens@kernel.org, jernej.skrabec@gmail.com,
        samuel@sholland.org, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
        liguangshuo@mail.sdu.edu.cn
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX4BZ/wvb311xc
 P7zaH6l8TjKa62JJw2xvT0sqB3G3+NR87fhrd3axs98ppNkOPZDT2V4oJBWiKsO2XbvBZTRL5uE
 4qtCK7de67gO/XeEyz7Y4MV3Rp1Zll8u7PTsPg9xCIXHJnaG+TwT3csYGIpSlE2ZECkmVCG6SUn
 CtWRxFb2rnRIuL+tJ+gI234Z/VQkPqr+z48aQZ1pbtlRFtP4/dM3sFTIVBw7n8kTKEI02Yd6ZIb
 jkOXHJJ/fExeTs74zHHPR6FrcyvtjaJ3qYOTudOBy/9Qq2WO8d1lKlK10flJL+MKDQddaujI2vX
 f2mCanmchbVbNUAsK1Ppt1Snkcrff2s1tzThMgXLugDtXcR+DsXof+ViIcAbrAermaeZR+CNKK2
 RI+kHMvNejpE2E44XJF56B0I1tBkvshoFYJpanBIHnQWmiM8c1uRr/OHbzqVxRmvvjc5Y3dK70Q
 L+0ENhU98rVzcCE2u3A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfXzXxAE8Un3RnF
 henVB7m6P9CUPXz8ar41KadNTSavLFCcTSEuX7RBSMKeA8ZEBc3TSUdqslsmQIJttqbsNq0xC3x
 2u8p27IyxUW2sBkQXoWBMBOSRgz6VvQ=
X-Proofpoint-ORIG-GUID: n3004Hnj2kfm3XvKI-lljZHyxw87_DCN
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1ae8cd cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=4u3zqU_lj7E6APEg09oA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: n3004Hnj2kfm3XvKI-lljZHyxw87_DCN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_100046_028434_7B3C02B2 
X-CRM114-Status: GOOD (  23.98  )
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

On Sat, Nov 28, 2026 at 12:02=E2=80=AFPM Tian Xuechen
<202300460064@mail.sdu.edu.cn> wrote:
>
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
>
> The D1 PPU driver leaves its provider and power domains registered on
> module unload. Delete the provider and remove each domain that was
> initialized. Also unwind these domains if provider registration fails.
>
> This issue was found by our static analysis tool under development.
>
> Fixes: 0e30ca5ab0a8 ("soc: sunxi: Add Allwinner D1 PPU driver")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Applied for next, thanks!

Kind regards
Uffe


> ---
>  drivers/pmdomain/sunxi/sun20i-ppu.c | 20 ++++++++++++++++++--
>  1 file changed, 18 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/pmdomain/sunxi/sun20i-ppu.c b/drivers/pmdomain/sunxi=
/sun20i-ppu.c
> index 6af1dcad4a76..7a539e09f614 100644
> --- a/drivers/pmdomain/sunxi/sun20i-ppu.c
> +++ b/drivers/pmdomain/sunxi/sun20i-ppu.c
> @@ -99,6 +99,19 @@ static int sun20i_ppu_pd_power_off(struct generic_pm_d=
omain *genpd)
>         return sun20i_ppu_pd_set_power(pd, false);
>  }
>
> +static void sun20i_ppu_remove_domains(struct genpd_onecell_data *ppu)
> +{
> +       for (unsigned int i =3D 0; i < ppu->num_domains; i++)
> +               if (ppu->domains[i])
> +                       pm_genpd_remove(ppu->domains[i]);
> +}
> +
> +static void sun20i_ppu_remove(struct platform_device *pdev)
> +{
> +       of_genpd_del_provider(pdev->dev.of_node);
> +       sun20i_ppu_remove_domains(platform_get_drvdata(pdev));
> +}
> +
>  static int sun20i_ppu_probe(struct platform_device *pdev)
>  {
>         const struct sun20i_ppu_desc *desc;
> @@ -164,10 +177,12 @@ static int sun20i_ppu_probe(struct platform_device =
*pdev)
>         }
>
>         ret =3D of_genpd_add_provider_onecell(dev->of_node, ppu);
> -       if (ret)
> +       if (ret) {
>                 dev_warn(dev, "Failed to add provider: %d\n", ret);
> +               sun20i_ppu_remove_domains(ppu);
> +       }
>
> -       return 0;
> +       return ret;
>  }
>
>  static const char *const sun20i_d1_ppu_pd_names[] =3D {
> @@ -224,6 +239,7 @@ MODULE_DEVICE_TABLE(of, sun20i_ppu_of_match);
>
>  static struct platform_driver sun20i_ppu_driver =3D {
>         .probe  =3D sun20i_ppu_probe,
> +       .remove =3D sun20i_ppu_remove,
>         .driver =3D {
>                 .name                   =3D "sun20i-ppu",
>                 .of_match_table         =3D sun20i_ppu_of_match,
>
> base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
> --
> 2.43.0
>

