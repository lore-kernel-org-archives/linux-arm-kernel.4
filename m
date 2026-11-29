Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B5D4606A323
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 12:27:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TnagSBw+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E4j3VECi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:MIME-Version:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=i50v+stC71udLglXFZSkQavJjLYCMb/XXe8xvzFpvbg=; b=TnagSBw+MrSRCaxl7vUmfFN4Ac
	qM6hTBfsX3/jRVVE4eBi90PBWcgSbEgk32UqGoIZn3rvzfss1VHhUR+VP0YCUM5T5wKRaWO8AVHwh
	ss0tyaQerUpZJ7YjWLvMGduqk9oDyupEOjQ0RPGukjrtTfn+wgsISxq3uV0qntn8Om1221Epd2X80
	kNYPpn+IfqB5Lwh+pH7WlJ1hLkrgZYTd74wFtgVXGiuavQad26BNfNJD9kpncWpeJUvIJmlXeupEP
	4ukS9RpsxDiAlVNsb8kxO3SWiiM2dHY1TNU/gNDGQawUwjSO55jtGqs/inVyK5nzoI9RJZ1u6kuu4
	w06gP05w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXdzg-00000001wtH-0jTG;
	Sun, 29 Nov 2026 12:27:00 +0000
Received: from mail-oo1-xc33.google.com ([2607:f8b0:4864:20::c33])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXdzd-00000001wsw-3spb
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 12:26:59 +0000
Received: by mail-oo1-xc33.google.com with SMTP id 006d021491bc7-716c0217635so11409418eaf.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 04:26:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795955216; cv=none;
        d=google.com; s=arc-20260327;
        b=BtzSeLUVrklGmAgb1LiEqPT3m64BGavCYGWIypOTd1Uvxk7DSL5H43THu95wwMHgd4
         1qUGyCqiQEPmBe/6EcgmG/KhCTlcF8xOWL7jvwhhAsHYlSrfg2LFlYOolsJDNI5sPt2N
         fkNZTSyIGZsDf52M9CxQPvPY8Vsj9eFn7S36XI6qkSDZO4oJiobeN6PZFmhrnktnddce
         /iIYrexOftBQzGKkPlW6579it59Dz+HggZyhk9KLJ/jik3zpk/A0MyTL5S5pLy963xZk
         9P1jE22t4ffy3nYx/8rqrx8DDvx4VBkN2Ep7ixN3rp9f+VcVyagXYPK8ONS2GtyBRI+W
         ii2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=i50v+stC71udLglXFZSkQavJjLYCMb/XXe8xvzFpvbg=;
        fh=W7pwh5BdacBfrl5duUvJqrBt7g+VmRFIZqM/GkCJHxI=;
        b=MAAfIdh+crJ+uPCkr14JXwU1sA1qRASF+RwSkLNI+nJV2yUazgvg0at2r3NI0wiVwO
         zSy26sH5fK2dOJ2voByffB2GFh7zfL+EOxd5/5lt5GiEXntOkkbxKBzbfEuOdyUAJcHm
         ctOQDIZZzk8QwFz7M4Y69wLaVGF24DcNov2FUGkwGQEqppZjnttqqpotF1naNzo14z72
         Zlkh0k7bAmzmjGc3avcRXoVr3HmdY33vr3Qmh8HPp3vjpPJFTx5i7OL1O3vd3bMCUqIt
         zF4ITuRdHTyMN9GVcjAlpRz75msdup5gWHRmMOA4JJSJRHcJShpWG/R82bqyePYIUh5g
         YB+Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795955216; x=1796560016; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i50v+stC71udLglXFZSkQavJjLYCMb/XXe8xvzFpvbg=;
        b=E4j3VECi3z4A7TtSfRxE36lQCw4dL6//1KQRJMqXiNckwUikGYu5eKV59TAv6FWpyH
         DtsD0bDpx8TxTptCJ4WSgM2/H2XAYhq7FsEw3FIo/IZ/vsic6C8o5WYFQF4EQUqi5EAO
         EYqsRQUKTi6b21HWgzqCayM6VM38m5MY7Sevv0vEGU9uNqlmCnT98W0LdsPZV99Wurdc
         WcBgbdaYzyS+bJvxbwEdhkHpQlLPMVK+7GRl4k445O+YWiYEvNFTT3DDgRfycWIvVGgN
         ByvwtDGRDm4dFhSf3747K+nCz+iH3gj9rprhSDbFygGZcJA0YqXdarAwxwaU9AMdjYp9
         0zeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795955216; x=1796560016;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=i50v+stC71udLglXFZSkQavJjLYCMb/XXe8xvzFpvbg=;
        b=spJQ+vASJh7+hXkh2UTq12doL4Ji9ZLBYrxoyRHmVGh0LDjUczpdzL0JET1vIf9ML4
         vzMlBvROL7nA+047O6ivCixufXusTt838Xcn8ywStyPNL/NMlIrU7zBAKOYoCeM345Ol
         J4qybZgXicoMeGu04RUcw9ghUw/wSRhOhZx0QyRdx/YuiaYmJVLL5Rj1CXG9HW2Ffjxw
         /gwxsBAJOijvEEGMMEDyQ/pxq/lcfm9uzSEYjhAmO8rqpdW9I0EInnHfBKiKkl8hqKyO
         aRBtAc6suk036BgpM9jgQH74+qrERvvoJOk+OyG/lzd5dtciBUfvDwRRI74Za85dNHHJ
         +1NA==
X-Forwarded-Encrypted: i=1; AL+hErGLEAJBMvVqAvwg/7zrvGVT+N1JTGFg/3j+tBLk7PEAtuGroYgN1OEpAdUkai9iPYjs4t5GnNvk06jwu8QoukIw@lists.infradead.org
X-Gm-Message-State: APuU4Z/T8JoRMAHQlU2aeuPaGeNceLVfN42sK8//lL2cKQMFc3fdAe6Y
	HYlUmkkjCF2pcku7ESHKXcSSa7wA/nV7qFKNZGE5GBZi3JXTa0HiuyrzYOjt3RliHnislyW5BKc
	egNabyTlRH8rd/Y+vs0BRu0wXxUnsrHQ=
X-Gm-Gg: AZFdTZd0aveHqhAyhAHDMBR6mig2d6rW9HBKoD1CB+k70T6RuwjZBI4T8W8++ps7vO4
	xpjxomEbyO1U39QV373zDVBsWbtBZBl19zE9fFFs0Nmi6pmfpWJilNMGokl/vmOcER2jLVKDHzD
	yreifkb50m1lDOo12wjF9fP7bvUngtr+meCpw/h7G4nLHaBdR2qBzKOn5YT9eOJ0+5USm1tFhLZ
	b2EqbB07shptxwAVz77jx36owoa2Wq4Zyehzcwu02+yMJkkHqvz045WUGE6/AL99ImLp0udAaq+
	m7TJeQa6bGNZ/9CSWwqrtCUQ77vFWdTa926ynsfL8rQPajFOOykCHohQke+45IGO8DtZh4z+WWz
	kBg+WjVcXOBfuC5zZJSZrxFOpICoMU2d9Klw8wFTLYeWiClJMkBox1PKL+RMnOjlXcVo=
X-Received: by 2002:a05:6820:a001:b0:71a:f98b:3be7 with SMTP id
 006d021491bc7-71b3956f157mr18784198eaf.26.1795955215734; Sun, 29 Nov 2026
 04:26:55 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 29 Nov 2026 07:26:55 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: YoungJoon Lee <getfeus@gmail.com>
Date: Sun, 29 Nov 2026 07:26:55 -0500
X-Gm-Features: Aa3M54qDkdOYnr1VMd4ydQF6aeALG9XnxJPgTDAHKtQ3-htJEUlrmRBRBteg5sU
Message-ID: <CA+m4KrBkbTK9CrQXQ5Oci0LoSJ+LisLhnRh8qj5dh=zDkOUSLw@mail.gmail.com>
Subject: [PATCH v3] cpuidle: psci: Skip Gaokun3 cluster power-down in s2idle
To: ulfh@kernel.org
Cc: rafael@kernel.org, daniel.lezcano@linaro.org, christian.loehle@arm.com, 
	krzk@kernel.org, linux-pm@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_042657_978473_A8A28884 
X-CRM114-Status: GOOD (  12.56  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a Huawei MateBook E Go (Gaokun3, GK-W7X, firmware 2.18), s2idle
does not resume successfully when the SC8280XP cluster idle state
with PSCI suspend parameter 0x4100c344 is used.

Match the board compatible and the parsed PSCI idle state parameter.
Let the default system governor select a state first, then reject
power-down if it selects the affected state during s2idle. Keep the
DT state and runtime governor so runtime idle and the RPMh
next-wakeup lookup retain their configuration.

On the same GK-W7X, a power-button test without an RTC alarm
resumed in the same boot after about 122 seconds. The cluster idle
counter advanced from 130 to 1014 across the observation window,
while its s2idle count stayed at zero. This test kernel also
contained the separate RPMh KTIME_MAX guard.

Link: https://lore.kernel.org/r/CA+m4KrB1p2u_y92phm-xpn3up=kebi1OmiVc3X4CCdFzHT9-5Q@mail.gmail.com
Signed-off-by: Lee Youngjoon <getfeus@gmail.com>
---
Changes in v3:
- Replace the DT node-name check with the parsed PSCI suspend parameter.
- Check the selected state after the default governor runs.

--- a/drivers/cpuidle/cpuidle-psci-domain.c
+++ b/drivers/cpuidle/cpuidle-psci-domain.c
@@ -18,6 +18,7 @@
 #include <linux/psci.h>
 #include <linux/slab.h>
 #include <linux/string.h>
+#include <linux/suspend.h>

 #include "cpuidle-psci.h"
 #include "dt_idle_genpd.h"
@@ -44,6 +45,40 @@
 	return 0;
 }

+#define GAOKUN3_CLUSTER_SUSPEND_PARAM	0x4100c344
+
+static bool gaokun3_cluster_idle_state(const struct genpd_power_state *state)
+{
+	const u32 *param = state->data;
+
+	return param && *param == GAOKUN3_CLUSTER_SUSPEND_PARAM;
+}
+
+static bool gaokun3_has_cluster_idle_state(const struct generic_pm_domain *pd)
+{
+	unsigned int i;
+
+	for (i = 0; i < pd->state_count; i++)
+		if (gaokun3_cluster_idle_state(&pd->states[i]))
+			return true;
+
+	return false;
+}
+
+static bool gaokun3_cluster_system_power_down_ok(struct dev_pm_domain *pd)
+{
+	struct generic_pm_domain *genpd = pd_to_genpd(pd);
+
+	if (!pm_domain_cpu_gov.system_power_down_ok(pd))
+		return false;
+
+	/* The firmware fails to resume from this state during s2idle. */
+	return pm_suspend_target_state != PM_SUSPEND_TO_IDLE ||
+	       !gaokun3_cluster_idle_state(&genpd->states[genpd->state_idx]);
+}
+
+static struct dev_power_governor gaokun3_cluster_gov;
+
 static int psci_pd_init(struct device_node *np, bool use_osi)
 {
 	struct generic_pm_domain *pd;
@@ -76,6 +111,13 @@

 	/* Use governor for CPU PM domains if it has some states to manage. */
 	pd_gov = pd->states ? &pm_domain_cpu_gov : NULL;
+	if (pd_gov && use_osi && of_machine_is_compatible("huawei,gaokun3") &&
+	    gaokun3_has_cluster_idle_state(pd)) {
+		gaokun3_cluster_gov = pm_domain_cpu_gov;
+		gaokun3_cluster_gov.system_power_down_ok =
+			gaokun3_cluster_system_power_down_ok;
+		pd_gov = &gaokun3_cluster_gov;
+	}

 	ret = pm_genpd_init(pd, pd_gov, use_osi);
 	if (ret)

