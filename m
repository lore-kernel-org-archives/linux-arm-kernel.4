Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91110606A337
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 13:34:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qKefluOJ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FvQLU5na;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dvZcQ8Ww
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=P0R59JBDEDfCt0y+gZCyTp7dtNtWQBlIrG8LfmMv4WI=; b=qKefluOJ4k9YA8
	QU/riqa+FTPQsFWS4+0Jdj71OkPdj3NsJbm+yloKCA9agjGtC3wFGbKOKysUZNlXKX8CQfIT+qj2O
	lX2gXW4+vMQvUP3guVCBm9F4SC7X3auADMhAv5Yzy7/yr8t/OxpGdt2x6v8PjEJ3Py55jEMNpYUil
	gW2BrNg9sJ17SrQfJhPw+0rySwxwNMpL393vTifXUI1+wcQSu0CoTkOg2jAf7ZEOnV9R3YMXP+oSs
	3M619QuyANP2BGlgTpsxwiJ5nRR53genXYnkIJ4M7M5UobOrAW32zjdX2iy1oEXZPm+o5TeaWgDLM
	rhbj58Wf168FWM/Anq9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdSfQ-0000000AgEN-28Xg;
	Tue, 15 Dec 2026 13:34:08 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdSfN-0000000AgDH-1qXf
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 13:34:06 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1VKT351413
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 13:34:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	P0R59JBDEDfCt0y+gZCyTp7dtNtWQBlIrG8LfmMv4WI=; b=FvQLU5naPVDXoHKd
	3OB4IIKTOl1CBZHt7dd+KDA6IfPq1Y/9ru8aUdkSNyAr20om2q8v3ZiOmB9FvxNF
	q3jGIE9rWbKNjGiAAbfQha64e6iT4eW3Zc72w3WBoDzHDlvOtUzvMw+K0rhjnlgw
	JVmrronVhzMvKy2UNL61kJCmWkhQZw45kxnuzOARtIIwPqESiB5QggZhiqAFil+R
	7ajgpYh27iDcodIajl0mlcABUd5N8mpmYfLWM+GW4XgNvOq+5vRFVkqZVScNJrQd
	2iO5lbYFMq8iFp+kaoSHtQMFP7HKJDJDEZRxeCz+ppVjcKDSCFMM/ecuc4Hyvc4o
	T1CrnQ==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6guknn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 13:34:04 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99089f9591aso162694241.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 05:34:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341644; x=1797946444; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P0R59JBDEDfCt0y+gZCyTp7dtNtWQBlIrG8LfmMv4WI=;
        b=dvZcQ8WwXVLuNK30FerGUkOzbAGmPvqPV5o+mlVys2Ai3pbUvaum2znh/HVjvn7HyZ
         +gADkx9KNJLHY5Tz4ZTMIQ9w9myUOIVsxuqDJPHq2n/d1IB0qpvfp0JGR2OULeb5b5yD
         ktvc3OMZ3cFS5G6i/slbpU5NJEtS4ulV6m6wDxORycqT775/sXpC00ZLxog7oErIpGBi
         ozCXn3QXLs2t7IRfJzanWTPcwSRgVY0EZB/j16/B8Y1HnqGokwDWevc9K8yr9jCVpcbm
         xEsYZ9ZmGT+quQVDJyz5IesiVJkzgYExUeu6tCvBrYcPai20i2i9C0p+ScnH6a2N0O4q
         TDMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341644; x=1797946444;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P0R59JBDEDfCt0y+gZCyTp7dtNtWQBlIrG8LfmMv4WI=;
        b=ymEwi+eKkQmd6zXr7pc3dMDksIMVtsPN6zBF71i93+5OtmZ1tqwAEX4TaE3IwmG4Go
         mpnBuN18N4hym4HeukBZamk3E3jS4NsUz4Ejh2qNGd7CE+g7Dk6eOVoofdRHvIo2FIWp
         AD9/YrZm7jPqQP7MRNBbLm10mZSGQP/e6V8NlHPEHdF59001UwVFLkpVppvlwjFcRumw
         J8L+UtNALZXuLCl6xFJiynKrEHVSOqt8PL4OOAYL5KvNYvJU2zIqyDRa9W8wXpbGpPBB
         cBeNlVU1hLTFP2i1xZSGOdHaO+vFGE9hlxmdR1aB3C5k/Psl4UEEc8yDmZ0aZ1crzBUD
         SceQ==
X-Forwarded-Encrypted: i=1; AL+hErGBSaFUFVDVa3xww0NUkjgtwimYXA+W7SZ/Ac+VR4Udh+Luj/Hv0fTlDVousH9Q3YzXxKnin1XWCdpz/j6rZrWL@lists.infradead.org
X-Gm-Message-State: AB4q+uHnsWpwAK5olK0FOEghev/k1KzCrzfbleF39kIiAR6GiGjvItwR
	dfd9Gb4hfDQj9yrhwKGlBI3ukEa+MVPDd/Og5Z8HjcMgFPi3hSj3rHFx0G89IEhOplfAGlsbWW9
	j3BPijRceYvlljisXLi42S7QhaZusa6+SfFuXDPxpIA+N7kvN1I8QAFFMjWUidtCqXoUFkxpEIx
	UAlMrvaNEHaA==
X-Gm-Gg: AZFdTZfakpIBAH4G12TLMUhLpa4TdfcSqc73P6LUXjcxR53O4TqQAiVGfeEWSgcQRbg
	peRAvIbN74FyHQJZrN1PsX3s5mwbSS9gYgKhU/Ha0z7U+uS0AV0ueaMYp1TNWG2dZAZLxy1ZeeH
	WUyc63I2c1HcfHijrk7lp/iYXsZneqEpCZK+45hUzdmNQMnJNqQu8g9oRa/CFtSOYM1xqLiVzyP
	c3yU9ERSsRBhYMCGwATrRkMrLWgcdngKgxibsOnJsRf3eAjpIx5JfKzb7/ucLi2MDOMlaYELofk
	4lRP3bAIeNrt/3sIyhhUxaGUeS+OZWj2Cdn2Hkzj3laqrSOgQd+kzKSYbWOocV1AAfjU9xloSas
	qWyd9oq6nZgAdwuWPDKxAaueFyiKKOAmSg9KmNhs24egSVTQWeAOyHZeffcqPPv62Sfz0ZRH6lF
	HFx8gMtA08taV+H7K+UIRxit2ahHlNf1ZUeu2SP8xj1JTsz5LSxNLE1mZyFIKyKvyB7VVCOtB3
X-Received: by 2002:a05:6102:b08:b0:7db:d7c:d5d5 with SMTP id ada2fe7eead31-7dbbeecc92cmr645232137.0.1797341643843;
        Tue, 15 Dec 2026 05:34:03 -0800 (PST)
X-Received: by 2002:a05:6102:b08:b0:7db:d7c:d5d5 with SMTP id ada2fe7eead31-7dbbeecc92cmr645199137.0.1797341643337;
        Tue, 15 Dec 2026 05:34:03 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm86254805e9.10.2026.12.15.05.34.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:34:02 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Heiko Stuebner <heiko@sntech.de>, linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org, Lee Jones <lee@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, "Software, Inc" <source@mvista.com>,
        Alex Marginean <alexandru.marginean@nxp.com>,
        Andrew Lunn <andrew@lunn.ch>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Arnd Bergmann <arnd@arndb.de>, Asmaa Mnebhi <asmaa@nvidia.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Breathitt Gray <vilhelm.gray@gmail.com>,
        Grygorii Strashko <grygorii.strashko@ti.com>,
        Jan Kotas <jank@cadence.com>, Janusz Krzysztofik <jmkrzyszt@gmail.com>,
        Jason Cooper <jason@lakedaemon.net>,
        Jianqun Xu <jay.xu@rock-chips.com>, Keerthy <j-keerthy@ti.com>,
        Laurentiu Tudor <Laurentiu.Tudor@nxp.com>,
        Linus Walleij <linusw@kernel.org>, linux-acpi@vger.kernel.org,
        linux-gpio@vger.kernel.org, Mary Strodl <mstrodl@csh.rit.edu>,
        Mathias Nyman <mathias.nyman@linux.intel.com>,
        Michael Walle <michael@walle.cc>, Mika Westerberg <westeri@kernel.org>,
        Peter Korsgaard <jacmet@sunsite.dk>, Rosen Penev <rosenp@gmail.com>,
        Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
        Song Hui <hui.song_1@nxp.com>,
        Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
        William Breathitt Gray <wbg@kernel.org>
Subject: Re: (subset) [PATCH v3 0/9] gpio: Fix lifetime, bounds, DMA buffer, and IRQ teardown bugs
Date: Tue, 15 Dec 2026 14:34:00 +0100
Message-ID: <179734157526.45613.8511539072248806619.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213164134.3360665-1-lee@kernel.org>
References: <20261213164134.3360665-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX4437ZIz5qOPT
 T3XY55q8DVCEeXCSIayvMyLLFSfbstE3OpDL16yL8v0MyMHRhE2cO6RoG2hyLrc5JtI7MmcqAml
 mwBT1n22V9tQEjcyn64Yu/Gxlmoksqk=
X-Proofpoint-ORIG-GUID: 6fai_ByUP7MfdruwEW5F328Oqmhphp69
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b2141cd cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=VUSkN_GpySbFFxuhOp4A:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-GUID: 6fai_ByUP7MfdruwEW5F328Oqmhphp69
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX/dbtMMPlioUR
 eO/BqBDNAWcCYHqK8ur9HsLEM2dAq7lPa8HLfGiHX1K9eI1DkqlT0jj9f4aic1ZNSBJ2reERNb3
 cQBJv93zZrEhcHorA+ZUeV3CMHVywmZ71tvhILVLjH+7ZNrcO55TCoWcwX4nltY7b4iIjihFOQC
 M/yF8I+SQQXS4z59JN8hZFFQIJ9yEMP5+zoPRyk4HSBE1jsYcZXlMMS7GGZsczbX//xE/IT2uFW
 Lw6WH3Ttq0N4gKOAKMikEnG0/BEzbUvsKsHTTOwWnHBjblZAldmtRsQBjRK3RfVYsQ2jpTYNbpO
 jsZqtMsqh4UpA+B8uSSBAulRVwaVJBy5OW7aDTT0rdz5kPNL9s1lIDxwnXYmPmc7cADwJln8w/H
 hmB3jmu13hGH6uPziCgewfKh24x4Fw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 spamscore=0
 adultscore=0 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150053
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_053405_485391_A816776B 
X-CRM114-Status: GOOD (  13.68  )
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


On Sun, 13 Dec 2026 16:40:27 +0000, Lee Jones wrote:
> These issues were reported by Sashiko.
> 
> This series addresses nine Critical and High severity reports across
> gpiolib and GPIO drivers, rebased onto linux-next.  The fixes cover
> bank-count validation in davinci, gpio_device refcounting in
> gpiolib-acpi, chained IRQ teardown in mvebu, pin-range error unwind in
> rockchip, fastpath bitmap sizing in gpiolib, suspend context embedding
> in mlxbf2, IRQ masking on remove in mpc8xxx, DMA-safe write buffers in
> mpsse, and COS_ENABLE_RISING bit definition in pcie-idio-24.
> 
> [...]

I'm queuing the ones that were reviewed and cleared sashiko. I'll let you
address remaining clanker comments in a follow-up or just respond to sashiko
emails if they're bogus.

[1/9] gpio: davinci: Validate ngpio against MAX_REGS_BANKS in davinci_gpio_probe()
      https://git.kernel.org/brgl/c/05a86b7a2153f94da495e48f5c57fa67c8a0039a
[2/9] gpiolib: acpi: Hold gpio_device reference in acpi_dev_gpio_irq_wake_get_by()
      https://git.kernel.org/brgl/c/e0559bc121228b6b7265cbf0a7749589cbe2b6b6
[4/9] gpio: rockchip: Unregister gpiochip on pin-range lookup errors
      https://git.kernel.org/brgl/c/fac1f0836597cb01e19d061df455af23b647429d
[5/9] gpiolib: Avoid undersized array bitmap in set fastpath
      https://git.kernel.org/brgl/c/90c87ac3faf17ce336bc6cde1da63409877113a3
[8/9] gpio: mpsse: Allocate DMA-safe buffer in mpsse_write()
      https://git.kernel.org/brgl/c/5d46fbd62334e90251ba94cde5c0032f06f6750c
[9/9] gpio: pcie-idio-24: Fix COS_ENABLE_RISING bit definition
      https://git.kernel.org/brgl/c/9c028d8718fce795bfb9299bb040179a8b135af5

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

