Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E89F3606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 11:37:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uRDPr7mL;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I9Uza+km;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=haJ0TWyd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1k5KYyCkVdTQLwfgCjF2oZmJeXamlD2rZ9zVFJIf+ug=; b=uRDPr7mLQXhjzu
	QIRux9Iykjt5qy9+4bDiVNfYhnD6pgMBvxsVg3+HdPOmGvVKBFN5pvBHuqxda38yIQLnpQMdnhhnn
	dJDQFMUQX7MRZheyjTAUfHPR4jP4XjmRxvwYNP6JnNYYsiz/Sf9ubzXVOFMIN1jVbmoFMIwbx6biK
	pai/dmQR45eE/4j9KuX4mEocDGCWjRmP4wOHHFwz8QuLP21WjzJATGQiITO5mHMPsVrdI3yKlq3av
	Yj/L7WSh1BNSToFEXZ9jeb4WPlcOraxVlwZUhyuPUfNESOUswd6phBoUOhP0ROzPhSGrSLzhsN/FA
	5Gcy6zE2mLEfk4b0Gpkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9nY-0000000Gaxl-2u90;
	Thu, 17 Dec 2026 11:37:24 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9nT-0000000GavB-3ZTn
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 11:37:22 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQpNj3463859
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 11:37:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1k5KYyCkVdTQLwfgCjF2oZmJeXamlD2rZ9zVFJIf+ug=; b=I9Uza+kmGHy7bdMT
	hiarU9pu67NVR+gRMFlOtSyO8ZxaIILtLrQoj1O1b3Od5zCcbxL/zbab0XL+jPF8
	nwJGxBZOwdRRq8X+srATanwsV/wOrZpjZBKziPmgvhgo/P4rNcXMr/nv7qSuLI0P
	XfJENk/rXSv+67qhx6zU5diOvwgq2BNI1+qaf15D+BpYRTHGNzlc8P+rKXJfLdkP
	kBe7blImG6lWPLGn5FllEIQTHs0yTw5p1R3usCS02ekyNJDx3Xoz1REODN4X+60P
	nTNR2Rv3l4u6pmSO6cvzS7N5ntSMX2J8F/Zv4SHjXDQ4p4dS54oFR6Bg/VZA5yxe
	fZU54g==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hghw5s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 11:37:18 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cc7361c62b9so507925a12.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 03:37:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797507437; cv=none;
        d=google.com; s=arc-20260327;
        b=aH8jwqxCy+5IDOPX1KLUYXv3sR2cMDdsEMFTvLH/ydV8kNgWmvNOz8E7ylMFrv0KBM
         Oxi9WZRegV1+gz6Q/eSmtSYYfEU3L6FTAqLcVyUYzKjSwjBTtXbiEgafvkfioF7TSXxk
         9xIdAd443do16+U/jpC+PQopUYuMrnqSp6uEz/Mwi61eVgzBZXo3OyWMoSOjmx8GLd0k
         GBgYWH5oGqnuBfadoA72mVJshISF8PG4rjKVIpr3Qk9BURRYlXgZLBJp7gaBbeUwj7Tx
         KvmIOHsn6VqhbbGbTyaLqSsMF+hzDAlXrDByZNZJILnGs2h9GZ+t3d2mrwzQ7GE38WA5
         FI1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1k5KYyCkVdTQLwfgCjF2oZmJeXamlD2rZ9zVFJIf+ug=;
        fh=VkFwcA9IZArpqn6XMD3b3PCn/oh9nCi48hglDpoCR74=;
        b=BdfnIwOZFPxkVCZGxv6fr6kJag9e8zWSWAW+sTeUbNaopitYoknFGRiPSu76eAa8wb
         FzVeWlwI4IRGbVQCqLqOp1PeFI5KAPGH/GU30Yekqrv0S/+FqFk5mkzo9czh6S+J7zRs
         e6rNOAGWP2C6DN/Ui1Bq0IpiCwYM88RiJJ16UoOwvjtThfeR4Pu+SnOYj0FrLIpZZkgd
         HBJAeemBuHUvYYQO7raepOuTLY9Ec0jXd/jv4P0A1JBsJzS8paI2WDQgna7Eb/nzBviB
         tbXOwmELl7oS/NvhjvhWs4kp1+UHKj+l4Yf13EIi0wmlY3tI901eqAB8ugLqR3crcU6J
         xaLQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797507437; x=1798112237; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1k5KYyCkVdTQLwfgCjF2oZmJeXamlD2rZ9zVFJIf+ug=;
        b=haJ0TWydf8wirznfPW8fGdd0A6KFWbyOrlMsHN+6BBxsmPrhFoMy09AmBbBUm1l9qq
         eb1qcat+HtzqxUPsgUhPxzRpPL+iQ4rLVOWPwSWU1nGHvj/5d/INE+hXbhRmMJEwWDlN
         UcDM42lfopxiyqysEVBIM5v6VTI41bYNexB3bB3zwiDsxRzu13QyCYHE7Wv/S/AA5ZWC
         cpok1AkbmC44lRGcjR6Wr6DyQdakXgCUsyE62Nb+pbr5FEY1GBAqygAmwXFCq71SE/Ae
         Qsfo76TyaEerGkHxtCZYHgZ05R7aX/GLyF0XuJgVDHLyRoX4kL4dmgomvIJeZbrbz79R
         nO6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507437; x=1798112237;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1k5KYyCkVdTQLwfgCjF2oZmJeXamlD2rZ9zVFJIf+ug=;
        b=l9pvB0lphQwpXMt8pU7yBcBAy6WcXgom54d/3AXuov9ov01zuYXg2OIRcxun9nvUm+
         WbaUl8dVPK78Xa4hZ/JAwEP8555oIEJD2Go78eUIKzlx6LbjucczqBlcG374/1EHbBcN
         SLftZR7woXpRCioTAPDT1rW1/pp0CL5LsZ3QmFC2vnViAZ3O9uRSDUSybf/zKpyq8wFh
         MKtRJ0La+qfcvad391fJwnxuc745tbo0zXaME/N2k7tMurHqOCdBub2P/LmM9DBdHGNW
         gpRuveScogKBRHZBCtFPa53v9BrMELsTx8svdy0XdDRQKtU1CsxBbFWrfVzrtOrmvb67
         H+7Q==
X-Forwarded-Encrypted: i=1; AL+hErG7Izd4pzqkeL9FwaXmheJmnaD5j6pOe0GYHTubWTRvep38upWVCQwzYfZW8d4iayXI5zse/FCtZRlfDtwnJ0JS@lists.infradead.org
X-Gm-Message-State: AB4q+uGYAy5R20TvunG9C0gAgZGydwd1JFmJxmMXKVLt8huL7Z8SgYIR
	r/oqMHHyBuITO9FHJaQ7NkR59X9uK+I9tuwI8DU7J9CoyaK+0B2I3SO/vNXjaTsPEAV41Q4TSSv
	t7EbWKFx1syPOjYJstB4Ro3IlRvCJ26Vu6yLzmdFpYQFLekYexUnl/V3PmpDgbAvOOsfEgy0RSJ
	/43kUJaFa+GyKkwgq2NrSCH/ED+HrO6VYsw1TH1d9JpMQBCXsmE3hJ
X-Gm-Gg: AZFdTZc2zCaimGImgA1cLc0+vFnt64aN1Lfg/bW4o32N7DmlxVc8WSyJEBKGGz6B73v
	tT1Z1+oTxPf8mgnSNMIZurRA+HVuu5CKd5cuPRnilRSME5f0gl+GrH6Vah7uagrWCkC/MWLTxBo
	ToFHAilRb/ccjKdYiH+Zh60Hi0aHL5+qKmjyTIxSlWa56b/8gG6o3W/BFmJvu19bsvqM+I
X-Received: by 2002:a05:6a21:3285:b0:424:9fc7:c5af with SMTP id adf61e73a8af0-429e7ca97c2mr1765549637.17.1797507437453;
        Thu, 17 Dec 2026 03:37:17 -0800 (PST)
X-Received: by 2002:a05:6a21:3285:b0:424:9fc7:c5af with SMTP id
 adf61e73a8af0-429e7ca97c2mr1765524637.17.1797507437020; Thu, 17 Dec 2026
 03:37:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207171927.59379-1-s921975628@gmail.com>
In-Reply-To: <20261207171927.59379-1-s921975628@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:37:05 +0100
X-Gm-Features: Aa3M54oisJqmrlXbPLyczaQfRsAEMtYJw_R0s--qInm3T25sCv17e9JqH-4L_Gs
Message-ID: <CAPx+jO9kd6MBpVsmrR1DiMc8mG3B9unKQa8uvNw+E07Q0rvxfg@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: imx: imx8m-blk-ctrl: Fix runtime PM usage
 counter leak
To: Yiwei Lin <s921975628@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>, linux-pm@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: BeOUNZ3QYpnDtORGfeW_3dqOMGh-v5Qy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfX0LjAv7AlKZir
 GWEJ+sYXgJTMTWJ8/tqJpYn6W+45FjJSf7/p8Uh5hKSMuwY0Z5qUytUIkzrcoD0yl+sZkdj5ynb
 N2YXXv2Y4CslCpjhdnlWYgmmaAq6QH25U/MJoxFTjvPZK4UB7nCtyM//+Wf/ENNCBITC8CWyZAp
 ePsCsE+Ve/8bmkGRtuuE+SYclCvZ67zIiZKEGRlqiEDDI4OhFyzaMazsUPoG5+bRrYOPg06FcGK
 CR+YxWKWSgBblHv3vzBXUTYWTGsb1QuIyCj11rUAa8nUihvlsaXVnDWdy4ZJ12kKVs+rGa0pXqo
 fJn34nhJsuacKC7GVDSofg0jLq11rtVzO4b/bTjY2vD58Pw2qsPdFRXRf/5qDRdg+Mmea2YznyK
 vrjmjMCKoYChygIjVXsftTNajFNPTdcsBM/7gNukTtGJKOXQ9rY4Iq6tbq3G77Pv8g5Qe9zl+tX
 28ytQ0J+dZD0Aa9TvXQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfX7ycig4ziBLEI
 KRX2ju/Kj1+wOhulG9jTKXmC+PBRH8H/pV48lRYCKBpIzUxdVHPqorPNrklqROUY6+ChbazEUWx
 7Rkt8noAPhQQ198c/FktoRnAIWeu6RM=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b23c96e cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=pGLkceISAAAA:8 a=LBGV95JceFQuPativXQA:9
 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-ORIG-GUID: BeOUNZ3QYpnDtORGfeW_3dqOMGh-v5Qy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170046
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_033720_095563_07B06F43 
X-CRM114-Status: GOOD (  17.98  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 6:19=E2=80=AFPM Yiwei Lin <s921975628@gmail.com> wro=
te:
>
> pm_runtime_get_sync() increments the usage counter even when it fails,
> and the error path here does not drop it. Use pm_runtime_resume_and_get()
> instead, which leaves the counter unchanged on failure.
>
> Signed-off-by: Yiwei Lin <s921975628@gmail.com>

Applied for next, thanks!

Kind regards
Uffe



> ---
> Found with a Coccinelle script that checks runtime PM get/put balance on
> error paths. The patch was prepared with the help of an AI coding
> assistant (Claude).
>
>  drivers/pmdomain/imx/imx8m-blk-ctrl.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/pmdomain/imx/imx8m-blk-ctrl.c b/drivers/pmdomain/imx=
/imx8m-blk-ctrl.c
> index 9df933a7a2380..1d93bd6a62a01 100644
> --- a/drivers/pmdomain/imx/imx8m-blk-ctrl.c
> +++ b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
> @@ -132,7 +132,7 @@ static int imx8m_blk_ctrl_power_on(struct generic_pm_=
domain *genpd)
>                 regmap_set_bits(bc->regmap, BLK_CLK_EN, data->clk_mask);
>
>         /* power up upstream GPC domain */
> -       ret =3D pm_runtime_get_sync(domain->power_dev);
> +       ret =3D pm_runtime_resume_and_get(domain->power_dev);
>         if (ret < 0) {
>                 dev_err(bc->dev, "failed to power up peripheral domain\n"=
);
>                 goto clk_disable;
> --
> 2.34.1
>

