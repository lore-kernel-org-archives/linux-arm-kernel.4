Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FD0D606A683
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 07:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dUWepZ0P;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j9Jzm6MO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gOVcQbcM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DP7GLdcGykmrg4m4TCDl+isysyxJ/xIR31h0qMacUHY=; b=dUWepZ0PMPWrU+
	Qh3YgKfD95O2rIIz5rXso5j1lgiBdSKBuPJ28e6aPxZLuXekvgbklzJ0LlaabBYxuOD9rHYp7XQlP
	RHGi1J0Q7BRAGkiJ2bGWDYXGEkYyfZiMdkJbwRUj626Kw8O2iHd8PgVm+xSqtWxDvOVaf6PF6ijsn
	sydFkI09sshdJkP22OvVSf9OSQknWzlyOWcfn8lwNUQLe9gFWX/V9OlpT0Z5PELQFfyWrYNfk2mJ+
	OfCtzCy4YIZeOOijAprb+j0cNXV6AQP5MM8t8RgCMNW2h1zAbJ1+XrSpYHi0WJGYUWEeR0Tb2GbtM
	1Pc2ewbMClsQX+AVF6rg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjtOP-00000002Ct8-0WqP;
	Sat, 02 Jan 2027 07:19:09 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjtOM-00000002CqB-1NGW
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 07:19:07 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 7026lmCK2111757
	for <linux-arm-kernel@lists.infradead.org>; Sat, 2 Jan 2027 07:19:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DP7GLdcGykmrg4m4TCDl+isysyxJ/xIR31h0qMacUHY=; b=j9Jzm6MOV9nONeMp
	3H3cp0akeELOj4omT2XfIZs/FNC6YATbEAz7y0D2OppAXOiDGCsvDyA45Uj4a+Cs
	IxSf2mc3CAVlfPxKWFuTIm3V6o/FqB60qD/wMZLCfgDTSDhcf0srQXPqASg0XYnW
	tsNxZXImkJQq3LzUCPkTAaBWS9TTgzq5vQTQarCJfPF0xd3kMHPjAhqHyCLQTTIN
	e7oA1h9ngJxm52TUkF6f5eSEgjqDsLzXfFzbEh7zO0LR8YnUaa8Ey3GuvnO4c4aj
	uzPqGIZU/313NM+HhkkVAPQcS24xLc4TMeNOF+7y1QXPoyPtCDGYYpWJkJOGzaBH
	Zooobg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jxr870cug-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 07:19:05 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8f250928625so9135749b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 01 Jan 2027 23:19:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798874344; x=1799479144; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DP7GLdcGykmrg4m4TCDl+isysyxJ/xIR31h0qMacUHY=;
        b=gOVcQbcMr1naFlBUwCUEllS/BgqY0fgPXslp0x/Ye1w3QG2POUkTM7hzSenHITsJ44
         7ffuWownXJT0EadFF6PIdTT1IYVEAxLk6CChUBeICkepwMxxYtSQZ3y+NZ73fcdU5Oow
         N40GR5kaSiSQK4PeBYBaRzCnaRw8JciVnkSdY+KtAOuNeddf/oM4X8BF9ivt3TVsK2QY
         byE8CXk3WEmVKiq6pQjF5sTVNTnaTJdtddBwet4xTS8Uq7jBNU/+8URh9rWsCXA5rJwM
         h6+ImmWeBKEIFUNXM9TZ3JmFHaXNEAsVuj7ugGgmZl8wqo/krDk8o1Asb2LKn2B81Ksi
         +5+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798874344; x=1799479144;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DP7GLdcGykmrg4m4TCDl+isysyxJ/xIR31h0qMacUHY=;
        b=KdYP30qmC+UxPntQ5tHXFsKvgi+11OjVuhyRru5xBnmvGLUJChze0aXGrfHLqBo0SH
         VUkuLOfxJwJsygpvhFK8c6vU9lflgWu5BaC7Hq9d2v2RcwAl95ORq2QlSJB8klaqiLrp
         Y4U4tsi1ETk/Q10ecirAtbgTAopsl8voR6Qthk9DTWUyJcmYlGFpp43e7vlBRWjKhOvn
         Z0Hd21a0i6vbJRuMJo1fW+/03eBdD8Eu1tk9ut3eyOvlQdd0v+o2exzpAX8+CCW+rwB2
         E1pDzRVnPyTwNvAZ/BT10h0umlcILPGPPDIvxDqkgSjqxfK6sQntAh4bNTuco6SBOZ9A
         zKgg==
X-Forwarded-Encrypted: i=1; AL+hErFlFlmwHw70cB8cA5ZVEnqMRLJoa/di6sA+5F4nsj9lsLOAqIGR2qHYPI1Z7xceZugnQmBTjVwMuQGQfFVnjbtq@lists.infradead.org
X-Gm-Message-State: AB4q+uETPergzIDCxN6FtT1UpTYRVtiUSlX5/RltlknjWOXV5nrLLyTJ
	1B2xoYX9Vshq9340URmZEQJxvUOEfeFHpRGLWQF3NTKH9IBCJgCO9NVD00YM7SQIFXX8oCKKC4H
	EvkEo4phRqMcGzc2GXgp1AIXYnSjW4boo5ReINuA2UQjn8lXDlC2Xma5cVFYRMy1HbaFyZfKiEI
	Sh
X-Gm-Gg: AZFdTZevxVRGMSoBNrkxepda8eK99Mh4ODfOGx7qck0rSWm/G6Mk8m1TNUDSM2a96eQ
	IPGOzh5KLKA7otFX5d23jb76JxOIUwgjot+mDsevHUwhtK6QACVz55vQB4PVlmLBXYrzIBdbqy9
	5H+obHT9vfcwJr16aK+YMinLxe0PobY0QNWn9Ad8s2R4vqM4Eq8J2EzJ4JdsgDKRk7x2GfV7cNy
	4pDWI/XOwRT1k2ITHt9Zj2UZr6x7AD/s1kZTfAj+YMBqwT04vaGsUKN+oVqvzgS8t6jDywDxf6w
	BcwVwnKNh54c3I/MjoABcQOcAGqMXiNl9e8/IFKCvziwxEqJk2pm8t7mfkt//nI1+haQ23svadu
	CdkgRDtN1IsOcqg/NfUWnnfDjW1hwVQIclm4oszzcdwFeh1aqEN6IXjEB7UcgX0jgrhqiIpkkZM
	Kvt7Sz8JHHfiLHPuTRog==
X-Received: by 2002:a05:6a00:3392:b0:8e7:3a0:a7ff with SMTP id d2e1a72fcca58-8f274e00e67mr27383545b3a.35.1798874344180;
        Fri, 01 Jan 2027 23:19:04 -0800 (PST)
X-Received: by 2002:a05:6a00:3392:b0:8e7:3a0:a7ff with SMTP id d2e1a72fcca58-8f274e00e67mr27383506b3a.35.1798874343209;
        Fri, 01 Jan 2027 23:19:03 -0800 (PST)
Received: from hu-ffaruque-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fc32sm29602822b3a.49.2027.01.01.23.18.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 23:19:02 -0800 (PST)
From: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
Date: Sat, 02 Jan 2027 12:47:46 +0530
Subject: [PATCH v18 6/6] Documentation: Add sysfs documentation for PSCRR
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-pscrr-framework-v18-6-51cecce4faf5@oss.qualcomm.com>
References: <20270102-pscrr-framework-v18-0-51cecce4faf5@oss.qualcomm.com>
In-Reply-To: <20270102-pscrr-framework-v18-0-51cecce4faf5@oss.qualcomm.com>
To: Sebastian Reichel <sre@kernel.org>, Benson Leung <bleung@chromium.org>,
        Tzung-Bi Shih <tzungbi@kernel.org>,
        Guenter Roeck <groeck@chromium.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Matti Vaittinen <mazziesaccount@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>,
        Neal Gompa <neal@gompa.dev>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Andrew Morton <akpm@linux-foundation.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, chrome-platform@lists.linux.dev,
        avaneesh.dwivedi@oss.qualcomm.com,
        Umang Chheda <umang.chheda@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-ORIG-GUID: plhWkrRW2wEZ05tXbUMDrbR-L6UmDme2
X-Authority-Analysis: v=2.4 cv=MsLHeGae c=1 sm=1 tr=0 ts=6b38a4e9 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=eG3WmpGALsbKIvMRAg8A:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-GUID: plhWkrRW2wEZ05tXbUMDrbR-L6UmDme2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAyMDAyOCBTYWx0ZWRfX14QgXFNwfxQc
 +l7Lu8Zplyu2nVK2rIDGSYxbeRIiR4t3Sh/HfN7ZjlbGG6f/k+NXHi7rrsY/2AHoFZXijyYt01F
 BziURKbusHz6dbfs8HFdR2+pkaODM10cR3IIyOJ0Gf798Ha5rSA2D8XjcMbdJavbulMDdwB02BA
 kX8F2w08iO+XfsrqUYmt6kqB4oZVdVcYC+p+yiwKjjG4LO3PNbk2ZtAOMaLc9zhBa2qrk3qZFky
 zSDVryqKB4i3HcDWYqSUWLmdRo17eHcXA2R7o5jV0lQEdivXDXt6uOeHc1EiEfnDz+CyW+0lBmX
 98n4n+Ek6SOrWZ3pCDSpeggw1TDKbt2LVqyUCEyrdIqKX9ETVSH3efYob+ECRzGf+y7ZNT3q86u
 XKt864eroqqIY04x15upZyGgjfOnkD2jDH4JhCO23rK+4HSPzZHH8BTDZksCbOZfw1zFs3Lx2xz
 hNrEOtR6PahgyvDD6Mg==
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAyMDAyOCBTYWx0ZWRfX+d8tRnXuHrgO
 d+reppaHOPa+3sVsteWInERw7nMFPXUnDUv+xWmY+eXDmxNSHerSBghHKIcbiOO+euf8EcCffEY
 gJ76SwJ2kfGN69jSTQ/I0kn+lHGxnc0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-02_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 impostorscore=0
 phishscore=0 clxscore=1015 priorityscore=1501 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701020028
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_231906_509111_E0206226 
X-CRM114-Status: GOOD (  22.35  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the Power State Change Reasons Recording (PSCRR) sysfs interface
under /sys/kernel/pscrr/: the per-provider directories and their name,
device, reason, caps, supported_reasons and record_policy attributes,
including the stable reason token values.

Co-developed-by: Oleksij Rempel <o.rempel@pengutronix.de>
Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>
Reviewed-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Signed-off-by: Faruque Ansari <faruque.ansari@oss.qualcomm.com>

Changes v18:
- Bump the ABI Date: fields to January 2027.

Changes V17:
- Add Reviewed-by tags from Daniel Lezcano
Changes v15:
- Add Reviewed-by tags from Matti Vaittinen.
changes v12:
- rewrite for the per-provider interface (providerN/ directories with
  caps, supported_reasons and record_policy)
- rename the file to sysfs-kernel-pscrr to match the sysfs path
- refresh KernelVersion/Date
- drop Reviewed-by: Matti Vaittinen; the documentation was rewritten
changes v8:
- simplify and clarify example sysfs value comments
- add note that not all values are meaningful on every system
changes v7:
- document expected values
---
 Documentation/ABI/testing/sysfs-kernel-pscrr | 108 +++++++++++++++++++++++++++
 1 file changed, 108 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-kernel-pscrr b/Documentation/ABI/testing/sysfs-kernel-pscrr
new file mode 100644
index 000000000000..6509f8e28037
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-kernel-pscrr
@@ -0,0 +1,108 @@
+What:		/sys/kernel/pscrr/
+Date:		January 2027
+KernelVersion:	7.5
+Contact:	Oleksij Rempel <o.rempel@pengutronix.de>
+Description:
+		Root directory of the Power State Change Reason Recording
+		(PSCRR) framework. It contains one subdirectory per registered
+		reason provider, named providerN (N is an arbitrary, stable
+		index assigned at registration).
+
+		A provider is either a hardware reason source (a PMIC, SoC
+		reset controller or watchdog exposing a reset cause) or a
+		recorder that persists the current reason across a power cycle
+		(e.g. an NVMEM or RTC scratch cell). The set of reasons is
+		deliberately not collapsed to a single "winning" cause, since
+		resets are often multi-causal.
+
+What:		/sys/kernel/pscrr/providerN/name
+Date:		January 2027
+KernelVersion:	7.5
+Contact:	Oleksij Rempel <o.rempel@pengutronix.de>
+Description:
+		(RO) Human-readable label identifying the provider, e.g.
+		"pca9450" or "nvmem".
+
+What:		/sys/kernel/pscrr/providerN/device
+Date:		January 2027
+KernelVersion:	7.5
+Contact:	Oleksij Rempel <o.rempel@pengutronix.de>
+Description:
+		Symbolic link to the backing struct device of the provider.
+		Present only for providers that are bound to a device.
+
+What:		/sys/kernel/pscrr/providerN/reason
+Date:		January 2027
+KernelVersion:	7.5
+Contact:	Oleksij Rempel <o.rempel@pengutronix.de>
+Description:
+		The set of power state change reasons observed by this
+		provider, as a space-separated list of reason tokens (an
+		empty line means no reason is recorded).
+
+		The attribute is writable only for providers that can record
+		a reason; for a pure hardware source it is read-only. A write
+		records one reason and accepts either a reason token or its
+		decimal index. The tokens and their stable numeric values are:
+
+		==  =================  ============================================
+		0   unknown            Unknown or unspecified reason
+		1   under-voltage      Supply voltage dropped below a safe level
+		2   over-current       Excessive current draw / possible short
+		3   regulator-failure  Voltage regulator failure
+		4   over-temperature   Unsafe temperature detected
+		5   ec-panic           Embedded controller (EC) panic
+		6   power-on           Regular cold power-on
+		7   watchdog           Watchdog timeout
+		8   software           Software-initiated reset or reboot
+		9   external           External reset input asserted
+		10  rtc                RTC-triggered wake-up or power-on
+		11  reset-button       User reset button
+		12  cpu-clock-failure  CPU clock failure
+		13  crystal-failure    Crystal oscillator failure
+		==  =================  ============================================
+
+		The numeric order is stable ABI: new reasons are only ever
+		appended. A provider may support only a subset of these; see
+		"supported_reasons".
+
+What:		/sys/kernel/pscrr/providerN/caps
+Date:		January 2027
+KernelVersion:	7.5
+Contact:	Oleksij Rempel <o.rempel@pengutronix.de>
+Description:
+		(RO) Space-separated list of the provider's non-default
+		capabilities. Being readable and storing a single reason are
+		the defaults and are not listed. Currently defined:
+
+		========  ==============================================
+		writable  the provider can record a reason (see "reason"
+		          and "record_policy")
+		========  ==============================================
+
+		An empty line therefore denotes a read-only, single-slot
+		provider.
+
+What:		/sys/kernel/pscrr/providerN/supported_reasons
+Date:		January 2027
+KernelVersion:	7.5
+Contact:	Oleksij Rempel <o.rempel@pengutronix.de>
+Description:
+		(RO) Space-separated list of the reason tokens (see "reason")
+		this provider is able to report or record. A provider that
+		supports every reason lists them all.
+
+What:		/sys/kernel/pscrr/providerN/record_policy
+Date:		January 2027
+KernelVersion:	7.5
+Contact:	Oleksij Rempel <o.rempel@pengutronix.de>
+Description:
+		(RW) Policy used when more than one reason is recorded during a
+		single power cycle. Present only for providers that can record
+		(see "caps"). Valid values are:
+
+		=====  =================================================
+		first  keep the first reason recorded this cycle (the
+		       root cause); this is the default
+		last   overwrite with the most recently recorded reason
+		=====  =================================================

-- 
2.34.1


