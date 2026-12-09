Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25679606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 13:27:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wnuVIMqA;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mcsIl4MO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GOpQ2R6r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3ax9mn/ofTf58q39y3RkDNLG6KLQ7HcJYu0WopzqAB0=; b=wnuVIMqASiQnpoItxOSNrOaGKL
	KwcXUxWfzxf1Bn910ChO1MiZuPz984E1pou8xUIcuKwInJpX4OUViefDrV0GGMRUrbn0C/hI7zGXm
	7yO9iRLJhg+60yGo112R6hHtCkXku0ztAY/vm+q5IuIff/RuLpb2/i9RSSli+2kQMnRjAtSFpI+7Q
	xCpf8kv6g9q/cbJBELqujCa+tDPu9TZqV0gm0uR0m2wgTKmHSXTTDEIeUwmlAGlHDMPoQtMlI8cRb
	hvwjPspSHDQqvGrfW5uzbpPoq48jz9GDSPBbvyFcTk2ssIz4vvgU7wmowOIVLDN8y7LxNHlhiMJBL
	on+Kvm8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHhZ-0000000C7a2-1aQV;
	Wed, 09 Dec 2026 13:27:21 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHhW-0000000C7ZJ-3Ybh
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 13:27:20 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASKCd423122
	for <linux-arm-kernel@lists.infradead.org>; Wed, 9 Dec 2026 13:27:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=3ax9mn/ofTf58q39y3RkDNLG
	6KLQ7HcJYu0WopzqAB0=; b=mcsIl4MOM9h0kKWbXDCsyo640+9WnYSDq37zITJd
	lj5ScIB1SGAu9m6hmck3LMH7DzxdGdgPQHaPqFYR5JlbF03L02ruz0XKDPIH7rRk
	Z/8D/IkNJznkHgpxGGpft/+x9w0G0vEG3qNP0BXYa912UN1TGdorwgfoH1X0w5lQ
	+q/913lbVSJQB88y3UtggpHH9/ZgUOrsOO1WjsjRqeaDBOq9ArYKikAl2oOMlTzR
	JDzbdSLfLQnOzBYturgUuy3HW/iKDolMKaLNXfrG11Cb2Jiy3YUJ7vfmiamBka38
	z3hZvqcpE32MrQVn6whKWSHhDG6L0fUCq8PUhK9o0iMAgA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqbv3va6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 13:27:18 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5c33529so599975c88.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 05:27:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796822837; x=1797427637; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3ax9mn/ofTf58q39y3RkDNLG6KLQ7HcJYu0WopzqAB0=;
        b=GOpQ2R6rkBuiGUUfYq2ZKM+MasNrZBueQtZp9mJ3lESfrn9JYPpvpV43aXy8Drpb1u
         1LESMk1Hrc4S5sFMSuTo7uGUdb25Ke7mI9OCwPfSkN8UtyXbhY0gvLE+usEQKUTrWTmt
         WYXXUxKeYrMld3hwM6icBAt+ARlUpjiVK0RwFAEAB3VNN1Adugirg8UtpSoz+r6ghEfi
         vUr33gO4gl9VPTmyxsyATNOBAak+hoQtWQJpaKIYInz8b7Q2sak9u4evM/7GzwN0T7pE
         W0dLv+yCLZGZQkTAEUnfC7Wl3to4Vi4cAs4pkmiUMCkoxdNsldlJShuZOApgeoJ+MUma
         1Xhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822837; x=1797427637;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3ax9mn/ofTf58q39y3RkDNLG6KLQ7HcJYu0WopzqAB0=;
        b=Y5K3vRxdkfdCcmHJCXF6Pe8xyGeRCWArtULymzOV9GuOc2dsu2Q1EEVJJGxgXL+szE
         J0Zsau4WdrMUAUrDrKgiErKsUMj5Q5/NnTKmJrLtEiIWOUYKX3Oe0Ej9ywTd2rbkx3dl
         xsRLbju74jYJ8bLBW6RVUd70Eo4s0XO5aM/fO061Dxi1eRG+cf/rc2dGohGPvbVROgsT
         xvnvgvrVnV9wumwkjaIgPzMR5g4Nww8KqN5Q9/655+wECIfxgxh0RZbZNKE4g5AUUbKj
         Mg28NGYHxwUuHLZqFeeGrLAPW/WvhwWjDWz5Eda5w+FdLds34W7uPI9AYPdbqQjnEWpA
         e+mA==
X-Forwarded-Encrypted: i=1; AL+hErECnlPFNlDjAjs7mvoyALwiaGgLR7m0pyHMRab510b578VwY67g4ly4EKbugHdl65o0AYWuCxjOZcpnzgIrrL5Y@lists.infradead.org
X-Gm-Message-State: APuU4Z/LF1YuYhrluDGjdIOIUXvCH39t9j+2iD7oP/IyZe3gcycHivlH
	0vlyNbAdkea1QC8seW3ieLrWudB5BXmG/MjPNYQm/lTRyfcZYs4llnpHUUahxoZpat2BA24XUHX
	gVze2TELrsNK1m9MBko4diNQxteMaoP3vEKCaKwI9+uxDE+scuSHpYMd1TLFf1uRtQK1Rdz6WFL
	szbQ==
X-Gm-Gg: AZFdTZdkuI8D5+OjtnDmskTLhej4CCZr8pv3ejrW/uikSVZCw5o1x3Z0LjMYdVgyCpZ
	JdhT8+CzFqY4X5f8AXnMlqtGAFkSVjSpSixnmwTOSxuBCYAd8dt1D7I9r2MlFS3pGErXxL2TNVi
	g5fUdsT90u5MUav1ZjN/D3iUwj4z4H6x1PUnSoGVoTdPCzV8wvqzYt/Il1RouT3R/qMUKWXaUCC
	75FolxP9BstXhSIGGBr8E3AGhua5RWHREp/3GoHxT5sGRxC8UVkuQiy4jQuyjrQGhIXt8rtvWvl
	ZWsMv/26sabgi6LZrj1G0JfJJd2Y6eKxIWHfM7kSwJ8DnMlLbzAxippckphiK1Vj6xVKiXlvnTg
	8HkaTuagiIoVUxA3Nnh1pj/BXStG5All8qiDfLjUy9YHWxtucrw75msvzGVpn2GredYeqyS3QKX
	c=
X-Received: by 2002:a05:701b:450c:20b0:1b3:be0d:696c with SMTP id a92af1059eb24-1b5fe712c12mr1947456c88.1.1796822837394;
        Wed, 09 Dec 2026 05:27:17 -0800 (PST)
X-Received: by 2002:a05:701b:450c:20b0:1b3:be0d:696c with SMTP id a92af1059eb24-1b5fe712c12mr1947424c88.1.1796822836914;
        Wed, 09 Dec 2026 05:27:16 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe65774csm9627645c88.3.2026.12.09.05.27.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:27:16 -0800 (PST)
Date: Wed, 9 Dec 2026 21:27:04 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Andrzej Hajda <andrzej.hajda@intel.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jonas Karlman <jonas@kwiboo.se>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        Jani Nikula <jani.nikula@linux.intel.com>,
        Rodrigo Vivi <rodrigo.vivi@intel.com>,
        Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
        Tvrtko Ursulin <tursulin@ursulin.net>,
        Francesco Dolcini <francesco@dolcini.it>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Pengyu Luo <mitltlatltl@gmail.com>,
        Chaoyi Chen <chaoyi.chen@rock-chips.com>,
        dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        linux-usb@vger.kernel.org, intel-gfx@lists.freedesktop.org,
        intel-xe@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        freedreno@lists.freedesktop.org
Subject: Re: [PATCH v8 6/9] drm/msm/dp: don't take extra references on
 multiple plug events
Message-ID: <axlXKDfj34f_SNVp@QCOM-aGQu4IUr3Y>
References: <20261024-hpd-irq-events-v8-0-6ee949e7a384@oss.qualcomm.com>
 <20261024-hpd-irq-events-v8-6-6ee949e7a384@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261024-hpd-irq-events-v8-6-6ee949e7a384@oss.qualcomm.com>
X-Proofpoint-GUID: lRx9aenbgU310ejRphx0jUvcqVGy4lFh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfXyatY/14G5aJW
 UiQi0vPk6iESCaWH/er+hS7HaCXXJbU4WKjMXHg4eNU6N4KE8Ponnzoi+GW9t0yTimpUYadY0q/
 0alw/5i+WG/xsNMrkxojAWORSxN5NFXckg7/EENm/0k4NYj9QMpEkZzadDIk9epPic9SzTBkaA7
 eQ8THcbMTD4tvIYpnJQibznBRMHCus3pJ9hjRO2YTvZj6xuVJ/mLU/tAYJ4aFDk1sEAz/jehRVJ
 cP9g+NrgWyq14JEHFYUjH1Gv2P+eBHWLm6gBUjBpxAfgxoXseEApHLUiIPdy83tc0sBVR6atFm2
 phIfx4VFwFXkDW1q8EpKzhFmDq7SXVaTnBuJIIiFloOq1XubHbn3g7LOJJFohwQq0xgucXJx6Ps
 TNjXPD1XFtrP4gFzgL4FPODI3QnA/DkoxG5BAaSU3sjd9AiAHYSPpRWpSDtGydQ42kcLLfbsEeS
 8Rjq8SlH/YjkIfdQuzg==
X-Authority-Analysis: v=2.4 cv=G/CJgNk5 c=1 sm=1 tr=0 ts=6b195736 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=JkxURQyaf2HWDfi6YhsA:9 a=CjuIK1q_8ugA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-ORIG-GUID: lRx9aenbgU310ejRphx0jUvcqVGy4lFh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX6RYoWk1OHSv4
 9p3Kb+5IPTu34egavuSG6AkmuwvySRXd3MGDhQPWC3pMfAHp0cVz6FspBHKVTMLdjj0C2jmodeN
 zK/P+jV9c101ApbvR1XZUIVtxMBrQZA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 priorityscore=1501 spamscore=0 impostorscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090050
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_052718_898345_CF8D5B28 
X-CRM114-Status: GOOD (  14.74  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Oct 24, 2026 at 03:35:22AM +0300, Dmitry Baryshkov wrote:
> The upper layers might signal multiple sequential HPD plug events. Don't
> take extra references and skip all further HPD plug events until we
> receive the unplug event.
> 
> Fixes: 3ea2d1c3d154 ("drm/msm/dp: turn link_ready into plugged")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

This change landed on linux-next as c354a5ff0cef, and is causing a DP
regression on Nord Ride/RRD.

  [    9.540062] msm_dpu ae01000.display-controller: bound af54000.displayport-controller (ops msm_dp_display_comp_ops [msm])
  [    9.541255] msm_dpu ae01000.display-controller: bound af5c000.displayport-controller (ops msm_dp_display_comp_ops [msm])
  [    9.541290] msm_dpu ae01000.display-controller: [drm] Using Transparent Hugepage
  [    9.541751] [drm:dpu_kms_hw_init:1193] dpu hardware revision:0xc0010001
  [    9.718545] [drm] Initialized msm-kms 1.13.0 for ae01000.display-controller on minor 0
  [    9.720976] msm_dpu ae01000.display-controller: no GPU device was found
  [    9.774131] [drm:msm_dp_bridge_get_modes [msm]] *ERROR* failed to get DP sink modes, rc=0
  [    9.827722] msm_dpu ae01000.display-controller: [drm] Cannot find any crtc or sizes
  [    9.829897] [drm:msm_dp_bridge_get_modes [msm]] *ERROR* failed to get DP sink modes, rc=0
  [    9.879727] msm_dpu ae01000.display-controller: [drm] Cannot find any crtc or sizes

I just sent a fix [1] for that.

Shawn

[1] https://lore.kernel.org/all/20261209131935.604069-1-shengchao.guo@oss.qualcomm.com/

