Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E892F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 10:08:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I3IkXgDr;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IN9fbS1Z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GJ4BZ9ew
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=r8OMg8/gIb9hI4dWJCdvtaBIp8GIbXivorPJgVchTX4=; b=I3IkXgDrpDf/LC
	WxpKDksCFztb3fMq7h51vuB4kky6TruS5NWO2boHDgYz3LyU+E4gD81j1rJQd8fXaRXWGuFXn5hXW
	lVKIdK/6GIGuaOoqnbE4uMiFhPVQbpUvVvG8r+Mb0seHMWPhgc8e0twj9asmNGiH3qgekikSRJy+s
	2YxeYHmgjvZ8lJI4QyaJoi3Fl+vXgvLNWODXMaMjEeavqAyJqgX3sEd3QDStOmlIJlhBF8uBB4i4g
	jLeQjwEX4DrhmeQ5E1lpisAW+DorXn8ALQw1KPyLbdPWqPOR4PmXNOwbMtREVZAt2nmIfuLB2F4b5
	RH5UoF9SwFWJYiEpV72w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPSF-0000000A6Ya-3kCe;
	Tue, 15 Dec 2026 10:08:19 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPSD-0000000A6Xu-07xj
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 10:08:18 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF5XwCF4029526
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 10:08:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r8OMg8/gIb9hI4dWJCdvtaBIp8GIbXivorPJgVchTX4=; b=IN9fbS1Z9AO356av
	kRVOZzT/m5XUad6R8vePQAiVkvmdd6H7N7RDwjoWpJk0Gx4pluW1YXB4/MntBpYI
	Di+t6h8NedS9m3C/saK/NtoFOrdSj0Yl9in7obyBtstSBIx/6Wl69D+HNGYKKsSG
	H1lKJz8DnR0xh46bHO12FvwVB2LkcyXOIHvD3TGbm5pPQ5h4bjMnt+AEJiJiQUAz
	tyyXYRhAb2FWak+BcriR0sl2MeKpdAGqZUGk6pqTln+/W99Ex7LJwH6XP3LF4cA9
	xpECqsKmsyHwXXhUy2ILPme+ioex8JERuP/Unc4bj/b+rmwOTk0BUeJv+fIRSYUa
	KxU16A==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh095aa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 10:08:16 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53639e47be2so7918551cf.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 02:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797329296; x=1797934096; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r8OMg8/gIb9hI4dWJCdvtaBIp8GIbXivorPJgVchTX4=;
        b=GJ4BZ9ewFbb+gKlW858kwaYerQ8p4kiy/TXCthSo59mcXWLrJn8Lv1yaZgyoGXqx+S
         wv3DFqyR04S8Fcl2F+NLAUldqZGdC/faF3t2anZLwgSxox2EchaBV0z08wbzQXHb7d7T
         UUKnSz9iYbhic+trxcbSJqEio9hNoqfO/OdAcEO/O4gu7uFy6V4q2O0X6sTAWqyRs+i4
         nlj4EnCjOehwsdKgVXaoFuvzzXS6itO4U4IP2fWxpPN+MZxOS3p8TWGOI2g9/AHq2xE9
         DH7xuxCtBDO93dncwQwFCfv1db18YzHY0thrWyPgoVGEnYtHqT2PMAG2Tq/ZtAt/lfJ4
         RM8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329296; x=1797934096;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r8OMg8/gIb9hI4dWJCdvtaBIp8GIbXivorPJgVchTX4=;
        b=aMhx8+sg6kJ5YAyqrOS7jzGdLvSD9uJZo+WLoyj1RVGaSUZX4tPKO5OeNhXuxnuoDf
         jhJbL9+vexHOdzmxasoLhYOSQ6mEGidZhVU2m9Gh98tbZt45J8CXsJfbxz40hXKe8Yq8
         ydnhNApnQ2O4lyZDi3VqzHNCRPHoNWJiFcvXeOxfl2r1iGZo19Zzqxs0v54eRmus5LI7
         +ZNaFfM9JkQ7p1tAeOcnsyXM6HohKf0NZCM4bKAv83SdZwxY2IXI61Fs1BfidEs8IBiC
         5ZYh6pWEKUglOBPl1OwmfRjqtY96JUKa2YB3fnGl179zE1+8uw9YmREq8vs6zS+TXf5B
         WFRA==
X-Forwarded-Encrypted: i=1; AL+hErFa8qvCg5ELrYaSl4Zr1jpDA3Yo1Et+C8Tx1y0eFCF2eYv6w64PNSXSvZoF0gFpFxhi/EtWsZPivD1UlWh6VO7P@lists.infradead.org
X-Gm-Message-State: APuU4Z+AfLME7JfINsSY+FgiuS31MFUjpAZvZX7nKw1vS8Y4HQKpAcr3
	AkaVc/4f6jj1JvKZkKY7Lg9FeMR26egw63ILDRO+Y30CX9zpFEZh1a43eQZ9UwrdGpYz7Mf98xn
	UwH6Aksdtxlxhb3YuNI0/Ptu553VOyOSkgcucbCc2iS8rIQn6LH9owdVzvmbO2eDScZxz3iA6Uc
	LDsw==
X-Gm-Gg: AZFdTZcHrHeBpIY/1vpLQO1U+5//GaYBzyFoT9xP4iHX978zSmpTiS0B4hpq7xBQSVB
	f4PLoRO2DD9Pe42lqHC8hicUkjs8ne7ULRfhmieJyoaXxP6ODw0oYW5vftXohsTuu5crHdG96TB
	VohMGk1G3SwCkfHTQKyXG0YF9xryWSpL1/zaV+A+YW2XWb+UHLwfgNPbfKvsAH71eYKssIObXvG
	cof6+JvrzORzLgaiEEsXB233goUmbOJigcBF/dfujUDw/+8X1HjbygfKA4C2Pej41E3C68gCkSs
	ZXSdItFGql3iCs2pjWc9QSlAVs8UzqRDa3z3qHladEpOiyiRyVNmgnyYURrnNt6oU1j/zidbPXr
	LdQq/vIi/FciIZOLMdpsBGByhN48iHHMHTxvyC/ewxtlLpcFGpmh34GxWKIHx5Pd0f1GRB5yqEF
	rBQR0mSYoaf2+u+yAuJP9ZXI29cU7MYlO+m7upqeEZQJBDOIHdxUUdE64tuEsy9mgvncSUD066
X-Received: by 2002:a05:622a:316:b0:560:2227:b28a with SMTP id d75a77b69052e-5602227b65cmr107873411cf.14.1797329295619;
        Tue, 15 Dec 2026 02:08:15 -0800 (PST)
X-Received: by 2002:a05:622a:316:b0:560:2227:b28a with SMTP id d75a77b69052e-5602227b65cmr107873121cf.14.1797329295151;
        Tue, 15 Dec 2026 02:08:15 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8911sm37370035e9.4.2026.12.15.02.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:08:14 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Ziheng Wei <zihengw03@163.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] gpio: nomadik: fix line label leak in nmk_gpio_dbg_show_one()
Date: Tue, 15 Dec 2026 11:08:12 +0100
Message-ID: <179732929028.28594.16176126729107519432.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214132554.227855-1-zihengw03@163.com>
References: <20261214132554.227855-1-zihengw03@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX9tHR5lR/Hjhk
 YWTr0VfC1owrPYSoCxXSXKCbZ5HSlPQ77qNtEPuXYMMlH/ju5nosNEkynk3W0TSxsZaPbJFsQls
 6Ok+9T1edfXY7wvoF0CpYkoonqvp8IVMDulx+JDwSx8MMlxM0u/i9N1lA9Ae9P1jJ3mCAyYIHsi
 4nx9jzGDwJuUi8tKoFjO9cCQJiVs03jJS7TefuPysFX1Zl+K6j/nZEjWHiAkCxsxbE0XrtQCai1
 /i/Iw5FPvtjkbZfTXyiZWi3VcgZ8YGS9XW+/wuhFe/agN16Y7s0QGHwZ1AKHEvROP8ORs/y7fOZ
 Dr6fNfqjSqF9fvdK/L0aKohW2KYMvJ4phkbB2tAlOTtAUjWIWsjtoL6FweLyRG3l/UbekjgYQEh
 /582IdtU+Rwi17sVtNyR1zQa2+tX0KluKGaQm7ByZ+ds3Q14xVxqLb6tKTut3RrVWvsey0LulZg
 5Lso2f91/361RoVxVvA==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b211190 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=n_zvBqYVOmfeBzSgKksA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfXw1GJWAuWm7RT
 DuS+JDB9cCyKoQ/+wgcN9As7WRNeF/XaF/GtKUlPsicIkmkCsjkLidJ9CYtnh1YW4LLj7FGTtzK
 7KmEl39NQ0tsM8MUR9+Qxxw1h2HJHdE=
X-Proofpoint-ORIG-GUID: x9zthT2lYAAWM2e_LLmexdVUrGP6puDN
X-Proofpoint-GUID: x9zthT2lYAAWM2e_LLmexdVUrGP6puDN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150040
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_020817_073235_5122339F 
X-CRM114-Status: GOOD (  13.54  )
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 14 Dec 2026 21:25:54 +0800, Ziheng Wei wrote:
> nmk_gpio_dbg_show_one() duplicates the GPIO line label using
> gpiochip_dup_line_label(), which allocates a string with kstrdup(), but
> never frees it on any return path. Repeatedly reading the debugfs GPIO
> file leaks memory on every requested line.
> 
> Use __free(kfree) on label so the duplicated string is released on both
> the early IS_ERR(desc) return and normal exit. <linux/cleanup.h> is
> already included and the kfree cleanup handler safely handles
> IS_ERR_OR_NULL().
> 
> [...]

Applied, thanks!

[1/1] gpio: nomadik: fix line label leak in nmk_gpio_dbg_show_one()
      https://git.kernel.org/brgl/c/567d998a3ecad398fdc3c2d9bdc9d2afdbd01379

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

