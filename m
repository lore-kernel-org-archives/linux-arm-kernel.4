Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F2F6606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 15:29:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mhrJz6q3;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i5kAFxWw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OZt70bxc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=czliNS1uJ4Oi02vvbf1P7pmRa9M1Af07W1nPrwYoqMM=; b=mhrJz6q3PcxHCG
	nYYfy+XBrli98JlzcW8aplU/ue4HdVSf8q7/BmeWUPJ3ljZXK/fAzYbYKIqPhpC9yOtnfqOAmPEF+
	cG83fP3EuVeRWsbKBmgxDzQUOEieqUnnHwX52tpvLcsUKecKlifxhK0OmSCukAL9VBzBwJBT8SvuN
	SGAsSIKGCrkynuDILODqG+YkKaaeKlg4r9qYjvhPVSeRQ8ha5iqGCp+AR4tX/r4fLHs8wVhnNaJEo
	2YY+8FAUZpxp9XHuLSD7DEOIsuqLpxx/6BNWcyxmjGErTe0n5A9fV6ZNSjO3R+CvXUrmnN5629wqV
	nHFftO5shmP4ShwBaI8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiZ8t-000000049fJ-43AG;
	Tue, 29 Dec 2026 15:29:39 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiZ8q-000000049eU-2oz4
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 15:29:38 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkisu2066489
	for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 15:29:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	czliNS1uJ4Oi02vvbf1P7pmRa9M1Af07W1nPrwYoqMM=; b=i5kAFxWwWakL5r2T
	FLRj92ggShA4YdvsFA+BhIjnTkDJTkmTMlv7EIGO5R0K0pMTj2ObDUg6horztBLM
	1sDfVfavEQ3rvx+uLp1DQeJVtqSvdSc33hY3wV8Fr9oAWgglU679lcEDYRlsUI+i
	PHPu8Kf9tVRVxbwb//dv/dY6Dx94pF+fiM/Ffa39LJF78A4QGVnHfjlrXYljZ1T/
	CnJIHIQAc2UDk/KgXliuwZFET2fFVCPKye4+BEUS6GKYQGi10/xJn2jKWSm2x6zz
	yhi5N+hmQ7nBZt1F4LppT6MU71Sk/gCG+/flMok8RU3x4KZWD1XlByLmID9+sJHn
	fSzQnQ==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuyd3hgc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 15:29:35 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce138f05715so6061078a12.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 07:29:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798558175; cv=none;
        d=google.com; s=arc-20260327;
        b=dxexe+XOsd2SyBkW9AsIuRo6m1a8u9hE6hT5VrwuVM0EWGt4VBBQbEpCCc6VKyNVGl
         CaMqj+6tpK9iTgAMyKWWlgEeC+W7V/y3wwC2TwN5g5K8Fwlj5WjfZBjQ3l06feUQBz8z
         hGUAkVjHoETdP4S1K3fJTnqICruKrxNB5FQHDCRMzQJgfrRAX9W3QT3FJyyLKNma73fo
         jbjZLAS+MZ/GJ6Mlj7edMVL2u2IE4Z0Tts1cbJNSDrglAL+Be5qnEIiHk1Hla7MiQYnI
         lGolJ59iCixzheAa50TaZaPlSd3ugCnGm9EiCvz6Mr3Oel+C9Emj6kh/MBFmmNhpUtl/
         tWdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=czliNS1uJ4Oi02vvbf1P7pmRa9M1Af07W1nPrwYoqMM=;
        fh=epldAm59hYdi/z0p0VoaavXyxaK7MySg0N6xOe1h0mM=;
        b=IRrEXp/AqF7ceb22ZOWroq1XNHMdL/pHzH5P5gxbWuHD6KvGKpk5Q7PLXXF2GkuadT
         A7jVBstHoxl4A5XY0/A3Syjiq0c0BRc8hbsb6P+Fsik1ft22GUHt0yHgeteZHt5vWZzh
         rL4QPMirHXyRgFxsp/MV1DEW7XYCwQhKK2Edp5M+TbpsgSUBrkjb2VpdF2nHHmCI7mXt
         foCYOf693gE7EM4a7vYLqlKqlMuYKXQF9X0IBwopKhLyAG8GK5mXKUJ2QS95EmTTfA9/
         9mCDWcQdS+96CT+Ef1iqsMxL/N+qBAMDbT2vvJ6R7cROEWepcCurXg8Ek9DiChqYgasv
         WJRw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798558175; x=1799162975; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=czliNS1uJ4Oi02vvbf1P7pmRa9M1Af07W1nPrwYoqMM=;
        b=OZt70bxcGvyoQJhUeyiePIWvsEpGUCRIpwE6wAeEzK1m0fzSDrxcdMfyFTudN9BSQ2
         RSs5rJo1XZcf0zDhdck6WUkAE3idiUcQK6Ek8mfpTRuFZmAsN2zh8L2yAsh6Geie5noi
         ue0jAXihbyt4s8pB6PyuFlp62OORcC9p2KVPbbNklcDZczoAWea3HcbBnAxdHv7hXWBs
         0pop/WkgkVC4VPIXeRoQtS8qlVb6k/I0qZdXST4uhQK6ct1XmWJhPHNQnCBgTgUy/nzg
         YvSfzcEfsj1hH3XaKuZiUfrEBLhp2WxvNkK5XKRIlKrvfMzYrcavG0iv84JMdutrW4ko
         m6GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558175; x=1799162975;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=czliNS1uJ4Oi02vvbf1P7pmRa9M1Af07W1nPrwYoqMM=;
        b=1f93xaC5OUivMwF6v9yzjM86GgY1dNMqBiyI/ARitOX+uZiXgNZv09kqBKQ7YGeSAV
         gxztRHPbrK3JKUeSSlbxqj0sWqlTBE661ms3tzvX5xraQ27HZ+mXoIKpleL9Kninmjgr
         iOeT4qEPf1/eUJq5FZ2zn1xHrEFvUpOiV+2toWDNUBqh7XybVRwwf66dG90SBXhhg019
         tJ3sjidm0P9D6XEOfeRWmLEYIIS1cBknkrXKiGxOc7i2ZBDfP6fIcoArcSRAvgZkPo2D
         1qM08Pc2Gqtx8O52Wdg8+csc3jc8Dd/l+/B5/5V4ni8mfR3GMGY3ZOP2pA7f2eJ/izSX
         GMyA==
X-Forwarded-Encrypted: i=1; AL+hErEKmZpEh2ytT9HNw6IabDt44VVWq/pI9h4Kzy4wsdkIRpWsych5oJyXkjqgPaoY6D8p7H3VmFBnpqzHX+wilaiq@lists.infradead.org
X-Gm-Message-State: AB4q+uFniCJUHZOGdzC/JejuF89FwAZ4Z4dWwg3ol3m8+RJbo+M3QiLS
	SgXJZfq+7FHTC1GSieuoYdOKG6UagXte37JRLoqUctjIYIlC3NIUeaU6x4y8FIGfUBPm1YsQStK
	vpQvEj7bkAV9MbOwoE1t4JSVAuZ+a8p11k/DnoAyeYsRdfy1ZRiDuKgNBPgJPOKDgaR5IuRGvDh
	PZ3tVGOKhxdMLiY1MqYaeSCUYz6apYhw7Z4nafxnCQoNZsmov0je82
X-Gm-Gg: AZFdTZeW+9WNLXJexwDtpVJHgkC5izxJjGv2XBN3vZFb2oeBfiBXTfnkqKB9F0iLMqv
	+wxdb5R3CfYfiu/7CX/YxS79MLO3L1PXz/VSPGC5j+cJ9jev1P4uYQ5Ezk7gKEKnCXOK6D5u+8Y
	M4h7kabxYSViTwhIrqbbXTdyGPDBPELCYCfr1Oh0X0KcxfpACnFpjQNvdNt2blHzwQRez7
X-Received: by 2002:a05:6a21:328e:b0:424:f464:c4c3 with SMTP id adf61e73a8af0-430df6cf309mr19722721637.30.1798558175189;
        Tue, 29 Dec 2026 07:29:35 -0800 (PST)
X-Received: by 2002:a05:6a21:328e:b0:424:f464:c4c3 with SMTP id
 adf61e73a8af0-430df6cf309mr19722670637.30.1798558174678; Tue, 29 Dec 2026
 07:29:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com> <20261206-clk-sync-state-v4-4-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-4-5990a685ecc6@redhat.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 16:29:23 +0100
X-Gm-Features: Aa3M54rDe0m87dVc94wfgWbEWjC7qqonyp9euip9gXRghSXD63xzU3n-oC6AU7A
Message-ID: <CAPx+jO_F2QmryCDdxO=yvgjgt8TdODFD+ABJBnmDT-57i0r=+Q@mail.gmail.com>
Subject: Re: [PATCH v4 4/9] driver: core: add dev_shared_sync_state()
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
X-Proofpoint-ORIG-GUID: Aka9kbWpIVXxNC-WvqSQI39EdpnhWYxL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2MSBTYWx0ZWRfX6xxIlO0CF6Cv
 +o0qXBvyQxgoJ4xy20JXFFV9lnfaejrc7en4acRNNZUlzxDYbFmFj/LqZx69xxQPWrzaOPd5K2j
 2cGFxKT3EyMmEEn2cUHvqxcKuONydE8=
X-Proofpoint-GUID: Aka9kbWpIVXxNC-WvqSQI39EdpnhWYxL
X-Authority-Analysis: v=2.4 cv=Ue7E26SN c=1 sm=1 tr=0 ts=6b33d1e0 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=OGjWj8McAAAA:8 a=20KFwNOVAAAA:8
 a=4TLvZH70k8p4G6NDsnAA:9 a=QEXdDO2ut3YA:10 a=3WC7DwWrALyhR5TkjVHa:22
 a=UYjydHh6ynBBc6_pBLvz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2MSBTYWx0ZWRfX/N0Yyd4qOpLE
 sjb+fH3L5sBXxbgPH55pBEaIeybgsdLYd6Ly7s0G18ZuiO2Fj3/HP+b0vLn4tjjfvLLVX3bOYHv
 8mh0r0JeTVHE2gKVxOJuqX1HuEATXvAI4ygbmZ3X4kC4M3zALgqJlCo7sLPcTB4iGMHzYHfkaEa
 o3hDPyML1FCB3JxSb83Z1j6c5+GPX3Zn2mlEhZRbaaLDZ4/FgM/+g91YdueKgr6GqLVxicw79JP
 jdLxpXXG57KR+9org0Tge0n4LRoMHV9yyIETthq9QU1h5Je2nzL1NKpD9gXqcZ/Ye4aq8bd0/tZ
 yusZhMOiYQXPo/PtHkoki9jrk9PxeguNLTkTMnZY9qJCMS1gjdZQ00O3qCphMrFgRDYY+nHyN5X
 K1J/OB4yWDxp9l8nU+wwIgXL6pTaKDIgpX04KT19wMl/nz6Pp0ZwoEM1rhfj6TMReGeFoHF3Crb
 6XGmN4l6LTYZKSJBHEQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_072936_747995_B8A56F3A 
X-CRM114-Status: GOOD (  25.38  )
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

On Mon, Dec 7, 2026 at 2:50=E2=80=AFAM Brian Masney <bmasney@redhat.com> wr=
ote:
>
> A single device node can be a provider for several kinds of resources at
> once (clocks, interconnects, power domains, ...), but the driver core
> only allows a single sync_state callback per device. At the 2026 Linux
> Plumbers Conference in Prague, the discussion settled on rather than
> having each framework install its own (mutually exclusive) callback,
> the clk, icc and genpd subsystems all install this one shared callback.
> Because they install the same function pointer, there is no collision,
> and every relevant framework gets a chance to run its sync_state
> handling once all consumers of dev have probed.
>
> Link: https://lpc.events/event/20/contributions/2504/
> Signed-off-by: Brian Masney <bmasney@redhat.com>
> ---
>  drivers/base/core.c    | 30 ++++++++++++++++++++++++++++++
>  include/linux/device.h |  2 ++
>  2 files changed, 32 insertions(+)
>
> diff --git a/drivers/base/core.c b/drivers/base/core.c
> index cbe05197d4a0..3d35becbc076 100644
> --- a/drivers/base/core.c
> +++ b/drivers/base/core.c
> @@ -11,12 +11,14 @@
>  #include <linux/acpi.h>
>  #include <linux/blkdev.h>
>  #include <linux/cleanup.h>
> +#include <linux/clk.h>
>  #include <linux/cpufreq.h>
>  #include <linux/device.h>
>  #include <linux/dma-map-ops.h> /* for dma_default_coherent */
>  #include <linux/err.h>
>  #include <linux/fwnode.h>
>  #include <linux/init.h>
> +#include <linux/interconnect-provider.h>
>  #include <linux/kdev_t.h>
>  #include <linux/kstrtox.h>
>  #include <linux/module.h>
> @@ -25,6 +27,7 @@
>  #include <linux/notifier.h>
>  #include <linux/of.h>
>  #include <linux/of_device.h>
> +#include <linux/pm_domain.h>
>  #include <linux/pm_runtime.h>
>  #include <linux/sched/mm.h>
>  #include <linux/sched/signal.h>
> @@ -3251,6 +3254,33 @@ void device_initialize(struct device *dev)
>  }
>  EXPORT_SYMBOL_GPL(device_initialize);
>
> +/**
> + * dev_shared_sync_state - shared sync_state callback for multi-resource=
 devices
> + * @dev: device whose consumers have all probed
> + *
> + * A single device node can be a provider for several kinds of resources=
 at
> + * once (clocks, interconnects, power domains, ...), but the driver core=
 only
> + * allows a single sync_state callback per device.  Rather than have eac=
h
> + * framework install its own (mutually exclusive) callback, the clk, icc=
 and
> + * genpd subsystems all install this one shared callback via
> + * dev_set_drv_sync_state().  Because they install the same function poi=
nter,
> + * there is no collision, and every relevant framework gets a chance to =
run its
> + * sync_state handling once all consumers of @dev have probed.
> + */
> +void dev_shared_sync_state(struct device *dev)
> +{
> +#if IS_ENABLED(CONFIG_COMMON_CLK)
> +       clk_sync_state(dev);
> +#endif
> +#if IS_ENABLED(CONFIG_INTERCONNECT)
> +       icc_sync_state(dev);
> +#endif
> +#if IS_ENABLED(CONFIG_PM_GENERIC_DOMAINS)

This should not be needed. We have stubs and
CONFIG_PM_GENERIC_DOMAINS* are not tristate.

> +       genpd_sync_state(dev);
> +#endif
> +}
> +EXPORT_SYMBOL_GPL(dev_shared_sync_state);
> +
>  struct kobject *virtual_device_parent(void)
>  {
>         static struct kobject *virtual_dir =3D NULL;
> diff --git a/include/linux/device.h b/include/linux/device.h
> index 429e39f647cf..6303c99763ba 100644
> --- a/include/linux/device.h
> +++ b/include/linux/device.h
> @@ -1145,6 +1145,8 @@ static inline int dev_set_drv_sync_state(struct dev=
ice *dev,
>         return 0;
>  }
>
> +void dev_shared_sync_state(struct device *dev);
> +
>  static inline void dev_set_removable(struct device *dev,
>                                      enum device_removable removable)
>  {
>
> --
> 2.56.1
>

Kind regards
Uffe

