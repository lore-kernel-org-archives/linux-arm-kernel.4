Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BABD9606A325
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 15:28:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N2kCe5xg;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NhaYkisf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E3mHcio7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zjn2recrM7QjqJjS96XqV7tYKbIE59OrfG6NqzUGZMI=; b=N2kCe5xgBg7e5a
	hvS0u1vjRATWx7kd3m6eZtsYpzKQfbNgiSXtSxae4I695I7vp2nzRPsrHBgNmjQES98VkRWuYSc1q
	+0Qh9PBbFjTWOsQv+YJ9mEqvTVDhiRZS4t6FG2vhJGdFB7DaBnO/6nj5fSdLbJmFgfMffxDToRdnK
	1yuVgvGaGwJ2pxXLfjXA8JK6rfeNbZgfUYBuzDKVYFEDXVqqZl4PfJ+hPFznL2zgEqL2mENmcOETI
	Ho1XrJyS5bvM+2q5zDsU1PC/4A9npiua17Uw1ynDz4RMz+tznrOeh1FAeCg7m4G4eWyTuqgIaRlRH
	pAygipvxxdN+zyHUls9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2Xt-000000019lu-2P85;
	Fri, 11 Dec 2026 15:28:29 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2Xd-000000019e8-3m9E
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 15:28:17 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvPOx511262
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 15:28:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zjn2recrM7QjqJjS96XqV7tYKbIE59OrfG6NqzUGZMI=; b=NhaYkisfzeozA8Hu
	SN3unmoJxicj2orAGU1IYH4FZhvl5oWSXMgGq4/nbpv7SGIieamsTslGBgQApfIa
	ZAlMH7NzZkJBptW7gYuP5Y9MugfeXuNqBb5MkGFz8gxT5T4+yjKfuYTcS3gnP1bC
	niolimUpYsSz9zw6kkCZEYxsxo+yQBdSMmfluNYj2i3JEO1Tm3HzdFMfBixG8ixQ
	cpbNPWhBW3qA/7So1qFxsHVErE1Q+tM9dCQYzkF7poGuVYO4h3DAM+YJkfpHfHj3
	DcBfAXwk6M0NoJNY7dpCpiK87kCWFFTYI734x3HoNGjocxVI/9t2C+Y9Bdhg2cvl
	84f9kA==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv1w29-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 15:28:13 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-990c957f129so784823241.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 07:28:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002892; cv=none;
        d=google.com; s=arc-20260327;
        b=HtMnjgIfpCjjYqXd2t8+NuykAcf2XiIWue7DF1bk/z0Lqf9SKQcJ5ib+fQ+VaojLLY
         G+W7iQ/zYv3HYNdmIVHPY3r/4ciBbb7xzDpojhZsJcURFvFvwpI1RrciLsPCx+Pd/TuH
         exAByA+zQwD8sC+LUZ+I7Gtk5rY1EKpTlbBVKh3h5qnv9fY6m6wlRtVpPwhM/kPJsusq
         CrPhIfNNubmAL/L9OWNwiUnVj/vjRmrWGe1ou5wyQBKf9zuMgOJegQuMcs1eVDC1UQ25
         i2/DZ+uT6RbmKbfrrxlEfk78Grx/KCiIy0hpVYd3kqY9/8tZXV2jLra+ylHRnuC/uvNR
         HSVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zjn2recrM7QjqJjS96XqV7tYKbIE59OrfG6NqzUGZMI=;
        fh=occZrTPJocWc9hzI9XZPq4RjMY0EwzijJceIlg9+rC4=;
        b=RZcJWODp+ImnKFalMyzF+DcG4iRBlxTutAuSQobaziw23DI943hOO+qVEJjHrocDYA
         SfG7P9CdAJkmK8D9EJrx/5yn7XBL9RgvltL8E2ECgsQdkofiFnuJPNtiAgjm/EkLoZOW
         lvhhV1hFMgUhabCxU8IPGKHStBjA13lrtx2EwLlA0GkmUKakV8boXzpXZ2N3G/pA6T7a
         O10OrOvUtpCXGhYTURN1hwS+piL/lkxhkzQRLLu5ZZGjjgHM/iSIp4Qfx8CDulFVeZyO
         reqTw9W6XpAxoFqNBVjgbtgpQfLLOuVBbXS37XrdaqtuNtAu6RYEA2HlTl1hKHDvPZEY
         UPTw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797002892; x=1797607692; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zjn2recrM7QjqJjS96XqV7tYKbIE59OrfG6NqzUGZMI=;
        b=E3mHcio71UmnydgYMJs7rOuLMgckzWS+GfruVl82XR819u/0FguumT874JysLj+UM0
         t0StBBV/1NtB7ALDWLExbzlkpbzXTq8I2ogWBoKg8NVIjjuecvfpVO4e2vv0r7HcoB07
         ZHgZLdjz/53597er+o1MDVMiihn5XC5TEAHEdAGR7Qi51+Zr/HRUtEoiBdgXLEbLiGjT
         DAIv2XERYQw3Pm+gycg4fUNui2ymT3xr/9z93wDdOCoe6s0mbtzxmYtKFSJIaxEnKrn/
         2KDJjEUeOu2pJyzECeyYmquA+X8SsAf7SO7K+xbnGNVsTuUAVayqVCBSDeM0gvaqzcco
         s50w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002892; x=1797607692;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zjn2recrM7QjqJjS96XqV7tYKbIE59OrfG6NqzUGZMI=;
        b=NdUX0O/0WpMUbJvdEpb3UbgP+9yIQ42D+F3pooqXWMzmamyxhjdwvTzYV40vBugT9s
         wVOtHNNS7b9mAxIKS+0wGiMoxNFAU21ySH/o60S3Ng4OTVz1+gaAUUmbcyl5ZEXIhAWA
         0sdSy8JbFouwdRwzvOh93yC+++pASNjBO8I7ZDcVI7d8zYsOqJV9FXYbbiy2nfxCE2+g
         4Hc5LmMQ428MyOCEzOfTOpnCIUWY8ch2t+HyHtL8JFe3Go7lVElupuSQ+r4jV5lNlHWB
         q/3ujo0ir8sWPRAxD1Yhz6TQXVF4sN4w02s98jAtV3Z7nHtXHz/zog2OEqHPaIuDDfv4
         E63Q==
X-Forwarded-Encrypted: i=1; AL+hErHm0oxOao5rUijaw2KRYCIc6Js6HQDo7W3xfcrNfDIUa/aXFFGbIyAZlOYil8JwrrjYwQZIYjGrMB9mSxEsDUsH@lists.infradead.org
X-Gm-Message-State: AB4q+uF5W5WzikzzxhmRvGBCCbxy6Oum+Pv0xOxzNXPpWJR2XJrVJbPo
	Vahf0GbiPifJU6iJtPkcCXJ96DhZ1+bF+UJzGBq7HeUbHy6JZkE/xIkEpbHs/+4yHOKgF/i+Mdh
	mpmX6WK2CoRLpNsAgXoDa4Wxb07O2w/iGjC9DbdGsqRIWLUT4UsrzlK1yaHyBPtBKkYW289L/kj
	fO21pdpqEzy3iW/olNiYZI/xbhovGCzEN7X61E+i8EkqKiGleBgfy0
X-Gm-Gg: AZFdTZc/EGWydm4bZPK7rpGfGmmOLwPzOq33xKfEm+VtoXV5KXe4g9gdyvVGpg57sxK
	wZck3P0wxYqA12ElH6DZLlouX46JZrIxK08YQ69FcmeqXOmfHGbVXr+oROGjR2gvZyQDh9QvckE
	QhtUJgn8x+ltP+Q8s+Sx3AE6XxXIv+Cun4nq0KLJ+GE3Vs73dFSIeqOtD6PLAeAHYkfFx5
X-Received: by 2002:a05:6102:943:b0:7db:14ec:f6f3 with SMTP id ada2fe7eead31-7db77cd686fmr1311178137.19.1797002892274;
        Fri, 11 Dec 2026 07:28:12 -0800 (PST)
X-Received: by 2002:a05:6102:943:b0:7db:14ec:f6f3 with SMTP id
 ada2fe7eead31-7db77cd686fmr1311150137.19.1797002891747; Fri, 11 Dec 2026
 07:28:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203-mt8196-net-pmdomain-v1-0-5a2afa7a2486@collabora.com>
In-Reply-To: <20261203-mt8196-net-pmdomain-v1-0-5a2afa7a2486@collabora.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:27:56 +0100
X-Gm-Features: Aa3M54rU9voWVRueHWhllGub2vdE7fzGEoxUUy7POY8KH9oJ-Smfcnna0RI7ye8
Message-ID: <CAPx+jO8=DHkrvJ=k=7K3tGYHkZdBye8p4u8ENs530Rzp7KuD9w@mail.gmail.com>
Subject: Re: [PATCH 0/2] pmdomain: mediatek: Add support for MT8196 Ethernet domains
To: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, linux-pm@vger.kernel.org,
        kernel@collabora.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: _wag9Ey4yimTdPcjREaH0i6tB2r9E5mT
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1c168d cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=QX4gbG5DAAAA:8 a=eerWtSv1X-ZjWBu8iXQA:9
 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22 a=AbAUZ8qAyYyZVLSsDulk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX6tVc7Ozrc0a6
 LoMHfvJTsNJea99IYAok0kzr/EHi66FzYW1ftnudF+4T4G780DOdyQHxAXL9W9gyMf8YVOKMn4g
 zLJ5Ibzh//bCGhPuI2MtxW+FMiWw2wkoC9344BW0FwsfcNZhMLwsc5z2m16/qHxfmqlX+OSEpc4
 ZoHaDFunKmF3ooJbNTMmoyVbvNMy7QJWSsAPxgYvjJPipSz6lTTAroUOgj6A9TF5ZwqZ54Tvbf/
 orFU+8ZCWfPzUQV3KDba3tTSUGQZKKTkGkV2J1X4rGzOw5EuRI7SadClyVe4yGT3/QzxHr3FSS1
 7ddMEAjAo8ARsr8sd7/uPyU0kAZheGRfSe4fe98tkfadzXf5QWkB/tx/+mwUUDFxCxSTDCL0cDN
 akjoQe+B7p/m6Vdmsy8DUIMYQolr719hu62YMiP7DrOo15ApMZJ4QxUdl6yh024c/WcV+jX9k/7
 m8lldAR6WmIxQWPj0CQ==
X-Proofpoint-ORIG-GUID: _wag9Ey4yimTdPcjREaH0i6tB2r9E5mT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX4JzBxsk6Xz4a
 Ofzv411eNH+6O82v8EFsxlMXM6ss0UGadT7cBcU0NFM8td6irBiFro8QbAUb7RiEuFYX0krAGz1
 C7YWacMrv5yUgalYEFxcH+rpCCq2+IU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_072813_943014_E258DD9E 
X-CRM114-Status: GOOD (  15.45  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 3:37=E2=80=AFPM Arnaud Ferraris
<arnaud.ferraris@collabora.com> wrote:
>
> Add support for the Ethernet-related power domains of the MT8196 SoC.
> Those control the Ethernet MAC and both HSGMII PHY IPs.
>
> Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>
> ---
> Arnaud Ferraris (2):
>       dt-bindings: power: Add IDs for MediaTek MT8196 Ethernet domains
>       pmdomain: mediatek: Add support for MT8196 Ethernet domains
>
>  drivers/pmdomain/mediatek/mt8196-pm-domains.h     | 58 +++++++++++++++++=
++++++
>  include/dt-bindings/power/mediatek,mt8196-power.h |  3 ++
>  2 files changed, 61 insertions(+)
> ---
> base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
> change-id: 20261203-mt8196-net-pmdomain-acd08dabce15
>
> Best regards,
> --
> Arnaud Ferraris <arnaud.ferraris@collabora.com>
>

Applied for next, thanks!

Kind regards
Uffe

