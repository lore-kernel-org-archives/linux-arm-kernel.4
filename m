Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A1A1606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 15:37:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4/D7Jo1l;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=krQ+l/o2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j9G9oRns
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=e8cKpegMzgeLuYkAGYQeGaBKuo5jeRzG/kjJ6WS5UEs=; b=4/D7Jo1lM9oJVI
	ufu8ck9LoHRCYNYFvlv09EKO3iriFtZXGjiUAjaDdBNSC2RAYTBQYr1jRTG0EYY8OeGXqRhGGwSH3
	EOuYvoUuZCXXkeQiGtNFho+bwIzYD3xOHwv6+XtKmJg5Zz9cB8CskV9ZFR6VaSdTqZim7cgu/GSpr
	+th/myItNNLRrljBkBA8ps6BH4Wc0E7ZlZLbT3+B+UoYV3WrEtlyDPWBeo7l03xY5wKzvPVo8YKS/
	FxIBPRgJBL/P1iaKwGlxoSD/KcP9OHvlS4SeQR3Wqlb2khNS2fY21+bvdhQyZnykPyEMCIHcgoaiq
	YwB8wNvriNY+XzGbAZTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiZGb-00000004Ada-12Fm;
	Tue, 29 Dec 2026 15:37:37 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiZGY-00000004Acd-3cAf
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 15:37:36 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTFUtVe321216
	for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 15:37:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	e8cKpegMzgeLuYkAGYQeGaBKuo5jeRzG/kjJ6WS5UEs=; b=krQ+l/o232M5hwHF
	73PQmUeRnIBZzK5vG//vuZb9WQnJbfZFCEwJEDmLEZA892dXCFd+vtwP/byTenij
	6QtCM01WdLZNYs0uUFGJcHrJmIy6QkKhfmD0j5hobnHVpoggrd36QN6R7TFm/gol
	YOKySHr7puihUNtyXVgfy4f/FgvbyvEctQtk4LpzZkzKnU+n/rz34H73g/6DX44V
	EvZd2pBdlns7kZ3lyUrcevrNLHs/+57Ip+1qNXxF1uijXnt1KJtAmpis7aHICaY9
	tgoCOVkmtcX7qRNJF//u/5xdLvmkg8/KdszTKbDqi5yHp/M8KWBPlCaIW3o2xsbC
	9Dstxw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvf89g2qd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 15:37:33 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f72c98ec39so62785985ad.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 07:37:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798558653; cv=none;
        d=google.com; s=arc-20260327;
        b=AGLi4nT8DPOWeK4Eh38PgkU3DPCJzWdNQT7Mx1MlYHnfxVAPVVzTxWBSWSO0Tqc8sl
         KIhm5LF6AAPUPtsrq2EH2tEGKLkwABWnHB4ITpqaldq8TXIlfQboihFQWK9gf2iEU2DC
         zGyI8rrEtLKjv3NMEcg55mUrRtYtrcLYMp5gK6Hy1WoyKbgCfto7rnYi47+E8WgY62tu
         SV6y6THijbKi26EJ5hK2HDeVI80JrgghB6zu0k6QgW+g60BEl/g0skifNkaSrU8jW+UV
         v53dN8UPzH+cYo5E/KWcy1n//wwhH+M1K6h7j3MsRQfdvH7XiJc3qdSU0bq2k1Aw7zrJ
         GYUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=e8cKpegMzgeLuYkAGYQeGaBKuo5jeRzG/kjJ6WS5UEs=;
        fh=KkdIE3TyFkbCn/FLlPTp0bpCaIw8uZJuYCsXtXdvPRE=;
        b=hU35WWOMnR9Soqw8DAbTPh5ntmCT4qJ0wr+8iBc/SwbVUjA1G7kACqgvDAMS7zMUSS
         h9mfEu9XkbwyhUclGAN8FdZ/TK/e8unLljT0SR/tna0dOUAxAo3Pqv6A+dhmj62ytSFC
         c/RmyDkhd6+cpfPB09df+/xev6n5yWdNeFEm24uSzqFQBFapuTvLh/tJnz/jKXuXDYYi
         ColmdcACSD7znBAjJsyuglHRDTxjGv7xeFf32vXOl6UfQfII75+y6nW1srGV7F2CkvgA
         S/yHNV8vB5Jc+9CAXEsKRcMIh55Vd9XE0KZYB9nMoPgk3hPm24D6ubUS0bfjkyj3diWN
         WOkQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798558653; x=1799163453; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e8cKpegMzgeLuYkAGYQeGaBKuo5jeRzG/kjJ6WS5UEs=;
        b=j9G9oRnsh+XRs9dq9lxKHE6f3jh/OOl5T6fq6kU8kfSJukQg6CefoOjBZvTFXh/pvw
         VNYhoUZSmzc7u9IZkc8TIpRq9yoHGN4P2TBS3vb55Hve3kRnClbNesQMyFTgzWcrQWh8
         kt5l7xBFU22AcwHZP+fRqyPnCel5MV+bp5BrBnunWjgGMZTVghOR9ve+sxSnDSFbunNV
         wD98pKdWEqtQAXJZ3ErG5rXYaFMeFL6tkMeeSTF81eD0aHdMB4slGVaHjOkolM421f2M
         uu6VEId//w0jILMuNEuN6WTE+FSCRFd2P5KnY8nyA3Hcaz0BdGAt7Thc9hVZm1U2f4B+
         jTYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558653; x=1799163453;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e8cKpegMzgeLuYkAGYQeGaBKuo5jeRzG/kjJ6WS5UEs=;
        b=yf6kCaOLelN9E1DfROHHhkYgQyxGehnzp+63JMGNmEdNb5QATN50JTiGBQkCwR2EN3
         7V0Zdl/FjQ6BQ6iDxeuKTVH/3J6xgEd6yB4BJDovk+0zQ93r94L6lD9Z2NaFJMZ3GpCn
         G8wLD4dsuVp6PpqEudHh7NPa7rt6Zsgf7awAKfckJjaub9uwpKO6KJSvWAXS69tYOELG
         ndVsq8fDDpOe9mQPqytwDDO7K9mVYlAjyFvH68HhtRmStWyyQD8EK2VQFxU1Sioqcwin
         TFeApe8DVj6+zLDwwd48BfjIQdalZzkZwgMyM8Rxa5jarFSewZkZqYSu8TV2tRigo+Ws
         u5UQ==
X-Forwarded-Encrypted: i=1; AL+hErH6D6gB3m/GCJM9YnohQlRskEzT+sCKNNgbTkaAJHWzmWG+Aa/BGOwIUiKtZti4xhr7me7W+gqN87FHf0dCC6Xf@lists.infradead.org
X-Gm-Message-State: AB4q+uH7NghK7dTjr16aB8da/X6cKpl2DF4hrxVJEcCEFvNrguqheTNl
	jDX1CLsfTuDYFZDFc9kw+4fDAPVZNDB0f6yDRJGQtiGKAuU62NkzpRw3STvcEQN4iNB/zqchl5E
	tAZPuYZ+taPhuIe7Heg0yW+6l/LNhhBN6Nr0F+ETRkaM0RovgEhGHlf7pXPFCM8BpapJmmIRk0K
	uyNTv3aDIVIK2jMFX925Q5NhpYo3148iKs7UMZTUWsVRIbHP0yhoua
X-Gm-Gg: AZFdTZcvSwE87EvfzulglC+3Fkl1si+4T4vsPXzczxGRxQ/wQoG/MZIhK4SuFPaXaE2
	T4DAzsGtf196KyYFoR2LhdHrTdnK/gi+4NHTw4m++L7vWhthD7gy6ZbKf8S3dMYtG2FI+hpSFKM
	fPIuJh7O91DIKL5lLyDmv6L3GfTqntYKwI3RG9HzoLQvIggujKdoQstmwueaofPAW+8ATf
X-Received: by 2002:a17:903:178e:b0:2f8:c96:1800 with SMTP id d9443c01a7336-2f80c961b7emr63969325ad.38.1798558652967;
        Tue, 29 Dec 2026 07:37:32 -0800 (PST)
X-Received: by 2002:a17:903:178e:b0:2f8:c96:1800 with SMTP id
 d9443c01a7336-2f80c961b7emr63969115ad.38.1798558652507; Tue, 29 Dec 2026
 07:37:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com> <20261206-clk-sync-state-v4-7-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-7-5990a685ecc6@redhat.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 16:37:20 +0100
X-Gm-Features: Aa3M54rUKg1KDZym8WouohKDGoU6Gbw2JJmiyQZ_-kwrG2DC5SCRDC2f0xtd4dw
Message-ID: <CAPx+jO-pULVyQ4ZBEq8pNJ0Qu6eNWma44Q8Js8a5icoi6cyUtg@mail.gmail.com>
Subject: Re: [PATCH v4 7/9] pmdomain: core: use dev_shared_sync_state instead
 of genpd_sync_state
To: Brian Masney <bmasney@redhat.com>
Cc: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Russell King <linux@armlinux.org.uk>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        =?UTF-8?B?QXJ0dXIgxZp3aWdvxYQ=?= <a.swigon@samsung.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Maxime Ripard <mripard@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        driver-core@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfX4vM1RZJok/uz
 YJ84adHqcKyzjYzct6/cYAavxiDNdLhcT+iyDbyeo8t02RQn9YfAo7FqLaYl0kBSxGx3P0gE/6y
 69B6VK5WuU/z96VqCwOejGJdLVhwMd6EW6hujJgSkhWgw4sGjW2WOFXg72B9DHgAm7zMBfoUkzT
 oQHMeVECx94bUIhntscLIX+p2B/Pzp9b3biK/Y9Nt4Suq6SH6HlyiDArHOgafKtnaCmgnaj55Td
 wmmVybHbZl2o3XLdMCnuxMZEnB0DtTRH/cJVjMbXU+IB+g5asH91qfMJJA66IO5dBVZQp2VnuLk
 bSXcstduqAlBZD4RLwiTBvE/LF01emlhPtoGMlSEA65uc0b6n/dc9bONCngkcvWivNtcLO5NkVl
 0oNNEUA613T4EZe4Ya2HUDvkCaxOSZtqVF/7Y427yFpMO8vBII7ivuus/xMvsWzCAAYa7Bv8l6E
 71cXbEHrotd4gAY4oeA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfX6Lt8i2HYE8EU
 VyyCMEscs7CP4dWgqetgpC+TQDGp1Kv8TGbRh5JnrDPuLJx47JfnwY4mItj1/6y8GREPhqHcyrc
 GSVQkvB6hcELykmCpbef1ocRwD7MI2A=
X-Proofpoint-GUID: yUMYIIOA2CZHXQvoEm7nmTaHSxF8oWOv
X-Proofpoint-ORIG-GUID: yUMYIIOA2CZHXQvoEm7nmTaHSxF8oWOv
X-Authority-Analysis: v=2.4 cv=LPzz05W9 c=1 sm=1 tr=0 ts=6b33d3bd cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=20KFwNOVAAAA:8 a=MEap7TFmD-h8dawPTwQA:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-29_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0
 malwarescore=0 lowpriorityscore=0 spamscore=0 impostorscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290062
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_073735_017923_10D1A502 
X-CRM114-Status: GOOD (  22.99  )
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 2:51=E2=80=AFAM Brian Masney <bmasney@redhat.com> wr=
ote:
>
> Set in the core pmdomain framework a sync_state callback of
> dev_shared_sync_state() instead of genpd_sync_state() for all pmdomain
> drivers once all consumers of that device have probed.
>
> dev_shared_sync_state() is used instead of genpd_sync_state() since a
> single device node can be a provider for several kinds of resources at
> once (clocks, interconnects, power domains, ...), but the driver core onl=
y
> allows a single sync_state callback per device. Rather than have each
> framework install its own (mutually exclusive) callback, the clk, icc and
> genpd subsystems all use this one shared callback.
>
> Signed-off-by: Brian Masney <bmasney@redhat.com>

FYI, this looks good to me!

Kind regards
Uffe

> ---
>  drivers/pmdomain/core.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
> index fb40827895df..737ee89f849b 100644
> --- a/drivers/pmdomain/core.c
> +++ b/drivers/pmdomain/core.c
> @@ -2816,7 +2816,7 @@ int of_genpd_add_provider_simple(struct device_node=
 *np,
>                 genpd->sync_state =3D GENPD_SYNC_STATE_SIMPLE;
>                 device_set_node(&genpd->dev, fwnode);
>         } else {
> -               dev_set_drv_sync_state(dev, genpd_sync_state);
> +               dev_set_drv_sync_state(dev, dev_shared_sync_state);
>         }
>
>         put_device(dev);
> @@ -2890,7 +2890,7 @@ int of_genpd_add_provider_onecell(struct device_nod=
e *np,
>         if (!dev)
>                 sync_state =3D true;
>         else
> -               dev_set_drv_sync_state(dev, genpd_sync_state);
> +               dev_set_drv_sync_state(dev, dev_shared_sync_state);
>
>         put_device(dev);
>
>
> --
> 2.56.1
>

