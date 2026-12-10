Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CB39606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 18:01:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Gw53NHAA;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lqaitKYa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W+AAjxlS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ESr2ha8a9qJnyLa8fLWRJVQ+Wep+rRsyOLDRHNd6KsQ=; b=Gw53NHAATzceoC
	jgA2JkdN5ghK87PpF9Paxwd8G8xSwA9x/4u2/QO9CpbQHEaMGEPRliCJgx0wfj3dFONc41ra5Wmkd
	Bcle7jHXsZTpaL8eArwgBtSRW2EMPtklxgpCLvJB7PMdPA6rowMub4lwbFF358L95fPj96GclzZFz
	2uGTs6azDgVVZHUKA+gQ1NljIEcg1ppT3W1jMk/6NmRoFpEc9gSobXn613wugbx10urPfT6Txn3JO
	tFPbhWoWnVirlU8zAddw2DPiUQO3sohRkYWcOt4nVWBWpGnZx4w4z+86bVboA0wz476EkL0vaPjIc
	0USjlNcu25MoSZSgDTQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiSX-0000000GDjL-2paI;
	Thu, 10 Dec 2026 18:01:37 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiS2-0000000GDQZ-1b0a
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 18:01:08 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADrxwX1715487
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 18:01:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ESr2ha8a9qJnyLa8fLWRJVQ+Wep+rRsyOLDRHNd6KsQ=; b=lqaitKYa5/YdAUkX
	OI2+cActCNklF2uRQJvw76tj1voDXLjcRV1LHpRx7HQjbIYe2u8vKRcomSOypFBj
	LPL0v3fv3PkwIVE/p/5tNitbKubv3K5HcyHQFF5TArF9mDZQo2DsxO1YNfPiIOHR
	vsVoX2dstA5gCjuPkBmP78uwK53NFBoP2r6gTLopjHTvgipkH4NAnh36zdZyh6vu
	BhqGUR9KCRu+MdTafSclSfGXNHJyTRAXwVGbA8QrU5m69oKIsg6x2zuR5iO1qEee
	SQtAGUX3fSy9S052K4BZviT+a4T71OVHDjLtaOkgVDe0J+UitocV+nPrZQX78W8l
	1Q2z1w==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwcd9djn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 18:01:04 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0a5868265so22651935ad.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 10:01:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925663; cv=none;
        d=google.com; s=arc-20260327;
        b=JtN+QkVpPjSWqES3lR53OHOcpL8nAX1IrhBGbShOjshCuJYwAEQ2XUXjh6KtGuSeJF
         8W5IUQqrD/Posb2fyNFJxJ3Q6r8cHAeszBIGN4AbuI61ooS6dkRAa755cM3bnKwA2F02
         IugdOiBGy+mh06klt99gDDPWQT08kLfsDm0ja9YYZnblFZNe8WWBmqbP6x6f6pYD32J7
         8uOStVRyCuQp6djEq8cR9lY1XgzJDw1XbkjiJQLk3xWWvDeRK40/R453MfnQ0TqPCmm2
         V/8Gwh/mmytZGvBJC3mvYMTJ423by2dzXDkT470UhtAKpkHIagUZdbpHXenPbjSQtvX3
         CH3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ESr2ha8a9qJnyLa8fLWRJVQ+Wep+rRsyOLDRHNd6KsQ=;
        fh=8bxysMQf9xyg3Rpk/JLtUTVLsJMgHGqsonkrW9TqsSk=;
        b=BQT41N6ycLtTLIrsPq4CBb0jMO62HTBuZNudTG1ODUE+VvoyjRbZf8kCxICWeb5z1X
         B71wKMKHbSymaVVJh1CN/HTrpBbn/sxPijLDv+xVmOGwDuNzKwbHrFvmcsIGivnHpMF6
         Jmb10+aZNCxDE3Vz89embuCzlSdmAknteS7rRc8ClyGfFqzqqxFYAApDo9hu58/b39P1
         be0Ztp5qDAz/v5pNItwHyMx5BjhKTc6ugE5illkKzhyod1mzAr84XzcuPAGy1hAeEImu
         OmJyWuYryYDNCOTp9ex4GmBiWYdyf5YJScOYBTq2KTZif62RnM6unvoZEhVATkCXeYj6
         j3dQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925663; x=1797530463; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ESr2ha8a9qJnyLa8fLWRJVQ+Wep+rRsyOLDRHNd6KsQ=;
        b=W+AAjxlSntLy0WSjbF3NbqeMmAFBta6XUEsGHd7/8Hz+aR0UmK7njJQpSyGyBnuPMt
         aDmZLsdGUg/5XU27zE15KmLPMEdjReTGvj1IFKrGAbIv3tS/E0nFG0wtDDv9SbwhH0zy
         4GSTRlVJfJ0eVrCTn5JhZ4ZMQq4/H/AK3LA0P0MKGPJsvFPkE96OHrUZj+/9yEPpN4iF
         A12SED3ombgNTFoD6RdhMFBBXHouNym8TjwHmaK3LwL6Aan2etK2C+LxoAe5Yb7hrrXX
         l1H0uBxvqQG/+bhuFw3XeqWnR9bVskKUfyyl8qOtP7H+XPH6xRKec+Vf88usiNIudXan
         kSyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925663; x=1797530463;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ESr2ha8a9qJnyLa8fLWRJVQ+Wep+rRsyOLDRHNd6KsQ=;
        b=zaD85ELL/GUX1Z/PuhXZpt0fXPNo7AMmYQnmijbQqV46JCkFlf828HFxi5Hh7bRBg0
         G/LCv979/QscX5vVSTA9BcLfVJFY4E0ue8s+rxJEqN3qgDmXvZAoSY+dR8kvSxS4k/rj
         FkkirmAzTuhxTGm8ZlW4IR5GSEkXCqljnGTX5zPn1iIiZTzF3LoaAFf8a/MjPiauEl4Z
         u6KAudfYTXXbxlJqOVfOfqJ6vhfyQGi3MpxtJ0cbxSHIPimdhfy0S3I2Vg/YnHtx39SI
         dP0Pkw6Su+5aLoU375/f2yFrDIH2frjIB+/I91IGZHmSn/toNAv+UzSRl2gC13NKu1Bl
         JHXw==
X-Forwarded-Encrypted: i=1; AL+hErEPRgMzBPvjhNhcchKPu2DrphbL/VFp8HnwLgdM6DZgBV6mhB/pqPUIX9/kTflyUknPahcX2gPnwA5NMQzMJsgH@lists.infradead.org
X-Gm-Message-State: AB4q+uHXyphqh5OKwvkAYsoS8HjC3kNYuaRHUa3np6b9rQCtPGT7LEhv
	tmN27ZxqsZTRX+bHplqdc5hliC5XoHl7mmxd6o5GhxSB00ZMXliDQO/GZM0v5rAiKz06p+oZ17m
	axWMq+ouOSbffqJisrxkGo0ObzTHhUFgDg+51ghTU6hA7SJ2i+4O7IgSzlVv7M/yBWsxeYbWgOQ
	UTMIQFoGUoZB3EwMwcwlaLN0krDISO01ucZqyD7f3AqzYjnBH8s0ga
X-Gm-Gg: AZFdTZfwibOcL3VJMF89BIJEeU7/PYIy76eCkHXfBpaeSLaaauPCxRJeZbP2huZAidf
	QYDHVaDez8YP+/qtPSscgLbT9s+UfauYeKptW0N0lzIjkU5512BbJYBcBPmLbxv2iEHarhAOIQ1
	BxQ2jk594j63WyqW6Cp5V2eBVCJTsqbgxzbEq945lrUKi8MeyjE6/WeFt9yA==
X-Received: by 2002:a17:902:da89:b0:2ef:e864:e0fe with SMTP id d9443c01a7336-2f47b7f33e2mr1567395ad.25.1796925663353;
        Thu, 10 Dec 2026 10:01:03 -0800 (PST)
X-Received: by 2002:a17:902:da89:b0:2ef:e864:e0fe with SMTP id
 d9443c01a7336-2f47b7f33e2mr1566845ad.25.1796925662844; Thu, 10 Dec 2026
 10:01:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <179598034233.2.15063208684049946861.pattern-ext-127.22@gmail.com>
In-Reply-To: <179598034233.2.15063208684049946861.pattern-ext-127.22@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:00:49 +0100
X-Gm-Features: Aa3M54pg-IepLPLDh-SoOo3lFTf9QAad_IYSGL9Dl1mxTiE5LZfL97jsBe3-Tb0
Message-ID: <CAPx+jO8b9YibiANafkVurFTMZxfuVv8Kw1MOzeJr8cC6fz5JYQ@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: imx: gpc: Abort power-on on reset clock failure
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>, linux-pm@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: umUmDcBw-jcOVgJiXVuqxP91jjWT7k09
X-Authority-Analysis: v=2.4 cv=EvpHPicA c=1 sm=1 tr=0 ts=6b1ae8e0 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=pGLkceISAAAA:8 a=5tpE74kzeM99d_dEk50A:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX7HXLV+6DUa3z
 nP8+xNlJaBKR+h6pabBWTWaq0XAiYrIVb/SDmUMRupW1UWl4ifTSAF1XBIRX2ZBU390ze7NkNwq
 AdSbGysysopuslYDEAfq3vdDJME28sA=
X-Proofpoint-ORIG-GUID: umUmDcBw-jcOVgJiXVuqxP91jjWT7k09
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX6L0cjxl5HLIq
 c/uyZ5lulFIV58rKOaYNVM2phaThNpbPAyRnHdVSHBbiwAd2O6FufuUqdxtZa73vB2BZDVLcKT9
 H7dIhc5kSZKS9usiaV/S+8yNpq7CYxvSYHEjM5c12zRnyy+f7fFcNLy4cX/FF6hBZ8GwjrFlA8E
 uJMUur6FYko9jWU7w9LcsQfrxDTlwsRbA4AcN5BhGRiM3VN8yBNEVoWV3QhS4hGdzkpm9B30CyH
 RbNxeIrspX/ObRKZwMBytZheBpY/FIZIpPRr1j1chHJf4IpB7bJBQTR7Ome7Z11PReI1s6+UQT9
 yW8VHBd45Sn74KpHHOTLWajoGnUmaV7Y/fuTrg8+CdZv8AT3YkMw2ZByU50dwtxauv2APeOXsT+
 nH+DJYd7k8iJ2R0Js85esIhxejav1i+RRYQ665p+lAybKJfa3MEwH3GuZ1RqhJWr7YjjrO/fAxK
 rkuL0A/w+LyFIUJ5nMw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501 phishscore=0
 impostorscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_100106_542939_5FE3E836 
X-CRM114-Status: GOOD (  26.64  )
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

On Sun, Nov 29, 2026 at 8:38=E2=80=AFPM Jiawen Liu <liu1298662399@gmail.com=
> wrote:
>
> The i.MX6 GPC needs the domain's reset clocks running during power-up
> so reset can propagate to its peripherals. On i.MX6SX, the PU domain's
> GPU clock can fail to prepare when it uses a PLL3-derived parent and
> PLL3 times out waiting for lock on first prepare. The driver still
> requests power-up, disables and unprepares the failed clock, and reports
> success. The unmatched cleanup can trigger clock framework warnings.
>
> Abort before issuing the GPC request if clk_prepare_enable() fails.
> Unwind the previously enabled clocks in reverse order, call
> regulator_disable() if the domain supply was enabled, and return the
> original error. Have both DT initialization paths release their clock
> handles and return the error before initializing or registering the
> domain.
>
> The tool traced the error paths,
> ran git diff --check and checkpatch, and built the ARM i.MX6 GPC object
> with generic PM domains enabled and with PM disabled. Runtime and
> hardware reproduction were not performed.
>
> Fixes: 00eb60a8b4f7 ("ARM: imx6: gpc: Add PU power domain for GPU/VPU")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>

Applied for fixes, thanks!

Kind regards
Uffe


> ---
>  drivers/pmdomain/imx/gpc.c | 28 +++++++++++++++++++++++-----
>  1 file changed, 23 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/pmdomain/imx/gpc.c b/drivers/pmdomain/imx/gpc.c
> index abca5f449a226..d881e4d61a40f 100644
> --- a/drivers/pmdomain/imx/gpc.c
> +++ b/drivers/pmdomain/imx/gpc.c
> @@ -101,8 +101,11 @@ static int imx6_pm_domain_power_on(struct generic_pm=
_domain *genpd)
>         }
>
>         /* Enable reset clocks for all devices in the domain */
> -       for (i =3D 0; i < pd->num_clks; i++)
> -               clk_prepare_enable(pd->clk[i]);
> +       for (i =3D 0; i < pd->num_clks; i++) {
> +               ret =3D clk_prepare_enable(pd->clk[i]);
> +               if (ret)
> +                       goto disable_clks;
> +       }
>
>         /* Gate off domain when powered down */
>         regmap_update_bits(pd->regmap, pd->reg_offs + GPC_PGC_CTRL_OFFS,
> @@ -126,6 +129,14 @@ static int imx6_pm_domain_power_on(struct generic_pm=
_domain *genpd)
>                 clk_disable_unprepare(pd->clk[i]);
>
>         return 0;
> +
> +disable_clks:
> +       while (i--)
> +               clk_disable_unprepare(pd->clk[i]);
> +       if (pd->supply)
> +               regulator_disable(pd->supply);
> +
> +       return ret;
>  }
>
>  static int imx_pgc_get_clocks(struct device *dev, struct imx_pm_domain *=
domain)
> @@ -191,8 +202,11 @@ static int imx_pgc_power_domain_probe(struct platfor=
m_device *pdev)
>         }
>
>         /* initially power on the domain */
> -       if (domain->base.power_on)
> -               domain->base.power_on(&domain->base);
> +       if (domain->base.power_on) {
> +               ret =3D domain->base.power_on(&domain->base);
> +               if (ret)
> +                       goto put_clocks;
> +       }
>
>         if (IS_ENABLED(CONFIG_PM_GENERIC_DOMAINS)) {
>                 pm_genpd_init(&domain->base, NULL, false);
> @@ -207,6 +221,7 @@ static int imx_pgc_power_domain_probe(struct platform=
_device *pdev)
>
>  genpd_err:
>         pm_genpd_remove(&domain->base);
> +put_clocks:
>         imx_pgc_put_clocks(domain);
>
>         return ret;
> @@ -375,7 +390,9 @@ static int imx_gpc_old_dt_init(struct device *dev, st=
ruct regmap *regmap,
>                         if (ret)
>                                 goto clk_err;
>
> -                       domain->base.power_on(&domain->base);
> +                       ret =3D domain->base.power_on(&domain->base);
> +                       if (ret)
> +                               goto put_clocks;
>                 }
>         }
>
> @@ -394,6 +411,7 @@ static int imx_gpc_old_dt_init(struct device *dev, st=
ruct regmap *regmap,
>  genpd_err:
>         for (i =3D 0; i < num_domains; i++)
>                 pm_genpd_remove(&imx_gpc_domains[i].base);
> +put_clocks:
>         imx_pgc_put_clocks(&imx_gpc_domains[GPC_PGC_DOMAIN_PU]);
>  clk_err:
>         return ret;
> --
> 2.34.1

