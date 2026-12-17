Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58CAC606A689
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 11:37:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I9hZqrSU;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SNXZuPXO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IHnC4ZRX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=szLJUPZbaedVK3UzdC7X6bpnEx1VxgFhL8GMvUEw7BE=; b=I9hZqrSU8QteNj
	DQ3yEbfxyUvT89hu9PBHJHp17dPSztx/TyQYlkqjh0knCvamo+hmpXubReLYLI6lpyaSr6kGfBhXI
	bsF16X1irqtOdIszmGNUoRJFK9Ux7V5NqFVPui+2KXv/xT62a31iI5cUoht6FY0tcob2wdFB4y0VD
	G9ixBKId8WdnNA00hSxisY78WOfvmKbTWbsbC0hiX7+Wb+TSOrnIUKFjuHBMW31D/+Bh8kJGV8RDu
	U3IvgFexdXQ51Zhol1++CpeAMnZYu2OE2cFRwK/NJC3/NGxweDbGHplKUD7YqxcYZTh6rmU4YGPqN
	/GI54L8HZbx0LnXiWe8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9nT-0000000GavC-2Mgl;
	Thu, 17 Dec 2026 11:37:19 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9nQ-0000000GauQ-05tv
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 11:37:18 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQg0o3463655
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 11:37:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	szLJUPZbaedVK3UzdC7X6bpnEx1VxgFhL8GMvUEw7BE=; b=SNXZuPXOzjXKYnit
	8Ze1J/c6hEWkhV16kUV+ce7wiZujG+lz6tg86zeosZzPCAJTDwOugzRx27aPkt1B
	Ps7eMrn6E1hsFvxJFZQ5QCpxDr/5p6tEm33lLOvHbAbRuYKfJI4jGFYHkBGbu2E4
	2CRIaIiVibWBHP6rvDqjKe4QOQZUpKIY9CbL/zeKLWqNMDvPRKu8bco4XJJtBbaN
	LRs/XlEJxOPbuccCD9lOh0Noyy0E/0bFArIzYdNB66vdRCFWa3NKmnl+FgSvk3UR
	WO8bix4MhG0hJoVCkSJwoFNrtsy0rCBwP99TkD48cLzNGIoEGZyvSvGaCmCe4QIj
	9F3Uow==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hghw5d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 11:37:14 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdaf2073b0cso477020a12.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 03:37:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797507434; cv=none;
        d=google.com; s=arc-20260327;
        b=EOZg4YXKy84rU+wlFJ4KHX1irD85JnyXlFomiaP2rD78V1fRdg1qr7SE6kzj4IslF/
         xSXZNGFF28xSHnROSsZ8rGxOIyUnAVu//SN8/oFXPZxl/29PajR99hWMLBCUeL9FkvqD
         ulPtvbvhTobPJgzJsh2J67LnPP9vfuYe4+wDS2YTUscQ4bAOIgYqxj05NwPnxscr5TUu
         AsBz4D7D1GueaOQxhNavTgirkUc4IIQcf4CH+hb7IoSv+yNQSVMVJsFLhzwrUwqVItjs
         kyoX49R+X8jmxMi7m7Jk5DyoB8b1CA9AyP+4RtDJkI5LqXm5L9fgdv+t9Hwq/TMT75QC
         BEQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=szLJUPZbaedVK3UzdC7X6bpnEx1VxgFhL8GMvUEw7BE=;
        fh=5INgXi8elL8p58s6wTW4tqXXc8mch2evbiTSB06//lQ=;
        b=DlXdo6lSt6NiUzSy13DwxAULw/GtJ1XaLnmNV7SoqnKglb5GKZIdXeDBKIYJTxG1lK
         Pba5wuEcSR7PHLBujDLuVrxJcjtgxAg2moeRhhcdYHIlycZFOR9SXJKmGEF4icdx3xY+
         rCj/wG9CiUpqxjVNBkPFJUcvdXhdTfrSqxK4oL8AA425xZ3VvSj/deUhuxtvd1FFwLyD
         hvLx1pkVs+Jpw6+6kcpNNzm7/l2IRd3XyGvB2aF+2/AUXEY+fLfZV0CDnZ40GRus5yJB
         wMLPFSOaNotelCCZi0AsDZs+zUbdpAgLIkGVjbtBXv1jIUUeDG/4S8FT8904XG/BwEFr
         4PYg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797507434; x=1798112234; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=szLJUPZbaedVK3UzdC7X6bpnEx1VxgFhL8GMvUEw7BE=;
        b=IHnC4ZRXKqfqVBHCGxrUx41ePgWsIw9cobFj5ygPWV5hB76dzwkEU5o2E+Jk5iQ0fE
         4Byw4IuhRwRzvokg0kGq1v40Gvh73FIIPpim3k7HQ/BXGynjEQUzuG8fSb8fVlEWFtQy
         EqG71e8+8/FFSDCSo1mf5E3S+D4oJ1ynCq7dZjw4yFnnqfkV33DMEU7C1hOPiTSYFeQz
         y7B+i7IuzWG1ShRRlLWsWH9myfJAq83GI//ODbI+o+HPqkYL/GJpMsCM6SO9oYFv90hO
         LoUpkYNEX5wAXgt5frxB56+RZklJXmKpgcjGAsPWFi/HHPs/uI6U7RN7zrIzHF7ybP6m
         vuBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507434; x=1798112234;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=szLJUPZbaedVK3UzdC7X6bpnEx1VxgFhL8GMvUEw7BE=;
        b=zzkMbxTUhMoYWaeuOGh2JXTOt/LCrj+gljo0xHfeFwsodZqIyxlp69s6CQainUeLxM
         ssRjxDiPpBQNmd85+76jIED66MzzHCro0sFGHab2/bXGFy7ZGWPR3NREXDa7JElLxdp2
         Lct2P89JefUdLdWsq3B1PG6Yf54AZXaEmlwkPAvTEuwwdUMlEh34zi3ob5iH4rNA6AZ4
         lrJaqh1C6aPosKdSSYE68wfL/Jkjus1Dl8oIm6ym3/KG3qr3rs9MuCEkY84EJNTzUUd9
         uWUueAVZp9qFbSm78Cjhew7pFYSTrWnGV9q65euXdG/b28XmVI1BMUQ+FwMFs2I9Y0tp
         yDkg==
X-Forwarded-Encrypted: i=1; AL+hErG9wGxb0lt/2yBhL6wLlU+7Us7dtyLOAdrqz1sc68yH1evdrwK3viK/WMpQ8keiBMvyLoqxSsus+PE4kUD82ZJD@lists.infradead.org
X-Gm-Message-State: AB4q+uFdPGBFf/9weDsjagpHWzkkA6q47w+kZNkJ+UZyJcidsWqRddE0
	1tpEARB1xj4yfVt1D8l/6tDUHx+edhi1v9XsLsR+KAbIZwacyEWkb+OugJAVyfO9UKjBWxy7vRd
	8h+eisra+WumX1w2+QN0F2llkKhxfRjPg4P24iUB3czEmQPCUlF3cva8mjLLm5O24zVl0Mw4tpU
	uG6pUNHT2iqyWdqxRu2wG9rZp4UrP0nVjGcsur8F4ygOdPqSpZXWv2
X-Gm-Gg: AZFdTZfjOc7pw+efGbz07rQWNaD/cqSVPf7qLJnwPCGrBF8SMzn8To75LldjAUgvmHv
	eZSWRW0oESJnEYB1KFgPFz5CfhGk/r16E0v3RZDAjq8FK56s+W4sU4M8yPKuMVPOGRNDL9X3nU5
	QAtA8XJ+scapxhioeupwhHGPWuDt1grS97AB3jFPrOn0xIuNWTIIOaWpbLPg5shTMu2u6h
X-Received: by 2002:a05:6a20:a11e:b0:41d:d0db:93d5 with SMTP id adf61e73a8af0-429e8aa9dc9mr1732528637.26.1797507433949;
        Thu, 17 Dec 2026 03:37:13 -0800 (PST)
X-Received: by 2002:a05:6a20:a11e:b0:41d:d0db:93d5 with SMTP id
 adf61e73a8af0-429e8aa9dc9mr1732509637.26.1797507433467; Thu, 17 Dec 2026
 03:37:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203-vim3l-npu-pmdomain-v1-1-a84e7b2c567e@baylibre.com>
In-Reply-To: <20261203-vim3l-npu-pmdomain-v1-1-a84e7b2c567e@baylibre.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:37:01 +0100
X-Gm-Features: Aa3M54ou_wxxIwannwxF0Gjk6RlRHOGo7xVDGSoadUAa6q-SY3Vjed3FV33dchk
Message-ID: <CAPx+jO8zn6CEEgEaXxaQxLBCUNinoZrYXY+ZunQWcc49YinkTQ@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: amlogic: meson-ee-pwrc: Power up all SM1 NNA memory
To: Daniel Drake <ddrake@baylibre.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-amlogic@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: fVi9_9TgNE7b2jNouXMpxd0_TbugOK6b
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfX/TA8Ua8B8AvE
 sx3UWK1Twf2+RrJj5s3StScku1vFdgRH39BQpbSAaby/L2KssXw/+VMJoCfgsgFU9E0QNsKW/GL
 JsYlZjhaklAEKQoTp+vPvDwn6AZRfqtcwQUa43d2EO0Y7qcGEiG9JDBFKLlj+Aw6GYiQpO9zcos
 e9OyV3QXe9Z9JanJYov3domjK8SY21I5k2byJXo5IVYLc7IgTlUU1FAN6zCqe+iTzDi8ns69QB7
 /Iq1vS46G9cNLpYPawRgt3FDj4vULlKmpN6oMuf9Qo6TEzXQ1+GhHalrXZPqZHUop9OXmPGV7LJ
 m+3Aja6Mbq4odLsNTMFQnrkzojWL03fX+TvkVURCe2tBanXu87kSOLNlWhDoMsK0JDiVTtZXlh3
 GOTPdhufaT0/FrzAhMPRgYYJAvugRPvXVxr2U1EkpYC8hfaPABRxl81/nlUUVaducWnLRf6NyuP
 z6hoUwbas59CE1BvIsg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfXz0Sab6LzWeC1
 BFlxrvGSLyXqYaW/smbXJitu4e6bpgohZGWOrAqAGHap6d136hy3yrJSGRf1nZL1zkkT4xMjr44
 QINzNT7RmVNRDrsVMMiAMk+Ju/BYzyE=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b23c96a cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=NEAV23lmAAAA:8 a=IpJZQVW2AAAA:8
 a=XjRdsQIvNCU-o9djGD8A:9 a=QEXdDO2ut3YA:10 a=3WC7DwWrALyhR5TkjVHa:22
 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-ORIG-GUID: fVi9_9TgNE7b2jNouXMpxd0_TbugOK6b
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170046
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_033716_951697_F812E687 
X-CRM114-Status: GOOD (  21.67  )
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
X-Spam-Status: No, score=-22.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 10:46=E2=80=AFPM Daniel Drake <ddrake@baylibre.com> =
wrote:
>
> With only the lower 8 bits of the HHI_NANOQ_MEM_PD registers being used
> to control NPU SRAM power, most of the SRAM was left powered down, and
> jobs on the NPU would never complete.
>
> Assign all 32 bits here, matching the khadas-vims-5.15.y vendor kernel,
> and also matching G12A since commit b131329b9bfb ("pmdomain: amlogic:
> Fix mask for the second NNA mem PD domain"). NPU jobs on the Khadas
> VIM3L can now run to completion.
>
> Link: https://github.com/khadas/linux/commit/26880f8932f5a03fce5481ddda29=
b2ec7ef45c1d
> Signed-off-by: Daniel Drake <ddrake@baylibre.com>

Applied for next, thanks!

Kind regards
Uffe


> ---
>  drivers/pmdomain/amlogic/meson-ee-pwrc.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/pmdomain/amlogic/meson-ee-pwrc.c b/drivers/pmdomain/=
amlogic/meson-ee-pwrc.c
> index 338f70d77bf0..7560603cab4c 100644
> --- a/drivers/pmdomain/amlogic/meson-ee-pwrc.c
> +++ b/drivers/pmdomain/amlogic/meson-ee-pwrc.c
> @@ -199,8 +199,8 @@ static const struct meson_ee_pwrc_mem_domain sm1_pwrc=
_mem_vpu[] =3D {
>  };
>
>  static const struct meson_ee_pwrc_mem_domain sm1_pwrc_mem_nna[] =3D {
> -       { HHI_NANOQ_MEM_PD_REG0, 0xff },
> -       { HHI_NANOQ_MEM_PD_REG1, 0xff },
> +       { HHI_NANOQ_MEM_PD_REG0, GENMASK(31, 0) },
> +       { HHI_NANOQ_MEM_PD_REG1, GENMASK(31, 0) },
>  };
>
>  static const struct meson_ee_pwrc_mem_domain sm1_pwrc_mem_usb[] =3D {
>
> ---
> base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
> change-id: 20261203-vim3l-npu-pmdomain-dd27e997791b
>
> Best regards,
> --
> Daniel Drake <ddrake@baylibre.com>
>

