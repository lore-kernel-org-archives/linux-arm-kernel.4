Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38122606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 08:21:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OsLAQknQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Blcgl3Ti
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ttFCLqrur2Ut4NQvnSJIIGZih/D5YQ4Jh7/vUbbY92o=; b=OsLAQknQ6j0lxiyVwJdgWIv0VZ
	ND+Ew0kPqpCJMSvTmfMU8mbhwlVYPbEIEP2aBbSOEOA7b8TahKzR+TpntP3Gau0BUqJ7JWBH5rOfd
	geeWPh+lCP8rau+TXTYgJkX1cU3y491TZiVaWmB8O9H+LcN9Dl/Oy+1uzmnTHAaIpx0ngNHpioHS1
	ZDxZWw8XLJPe+9ZhJ96lN3K0LP3KUR0sLVqAlmDWhpO0ruWMI2p13qxT/cEWlZOSTNklow8O2eLkA
	X21Nep8EMYtTrVdWtF8AuNK+2hwHNBDcenwRZj15smZgLx1NCYztpvSKzC1T5ftVLc5hs24dZtHjs
	czMaT7Wg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa7Uw-00000003P3t-0HIn;
	Sun, 06 Dec 2026 08:21:30 +0000
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa7Us-00000003P38-0FVH
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 08:21:27 +0000
Received: by mail-ed1-x531.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so2543696a12.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 00:21:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796545284; cv=none;
        d=google.com; s=arc-20260327;
        b=iDSBeoHqOqcJFEx5R7PeL/ftwWLsUYWTEvN1rYpe5kU/fapOtlzx7Pa0tYRpeUWgKS
         ZpObHsZxv+mpOzSN+e9zExzRzBm1wzu4379Byb+XwgzRcD2Kdx0m8YQ16zSOIcH7gfeL
         N3mPxwFvbayTjbW4oXEqmOWRBMiZAs55Lb57HGyQwYzuRRNaS/6+0WygM4L2zcaacc6m
         ke0pOQNyadm7D56OL/AAe+SY9vG1IHUO1eYrX0sv5PoTitmnuifwD/AhGLAkgCwiSJja
         cOewCMJBYtUi+jfPvb/6Mle5x+EtnmHjiDyobkxTuX92qguEu6D3SGSHfySlpQXHs0bD
         AJpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ttFCLqrur2Ut4NQvnSJIIGZih/D5YQ4Jh7/vUbbY92o=;
        fh=FZE0/Ss2HGvZZM+HYiSVVgcItZyWlZP6uCBVCKUGRco=;
        b=r7gAmatBtjcJht+wZalfT2o3T8oqrFZjrSAprr9bLKLYc0ULAHfp0N579jcFUQJJ2x
         hefMDu5Q9paHmyLj1Dw7C5QMXJm3oUyoPNUonZ0V6wWJTffGGBBd4mjyKx7zhsc/Qkt0
         np5oKqnUn+miCapHFPf2d/gdz4lyyKgizKsXGFGgNnyAbL95CFs4UMrO0G1wxe9ZuBMn
         DuJm3ki8zaLDABn9mp5No6epfLlbY9HgcB1I1+5McI0i+8p84GIVI3Rru3S9pPrhMsSS
         u3BcTcwdeVBdHHc6cEQar3KgFRzRTmrvJt3sznatu30wmD96fhs5n13LOMloAmAOJnbF
         jcWw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796545284; x=1797150084; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ttFCLqrur2Ut4NQvnSJIIGZih/D5YQ4Jh7/vUbbY92o=;
        b=Blcgl3Ti9znb+CqsDFKiORCgoSZrhHOUaUqvy9VBkZxu6xjDdtJfoK0lLDPa7NSTAT
         8QVH9PhfTyVed8sU0ThBB/21orueo0N2eMc8zBAyl+fVBMpwGjXkuD6c1Tc2nEse8ImB
         dG55na75Yc5zHeqgVvLJBbHFkGgW4Y4GyW6d5zo6FcYu6FmVd0PZlbsixgFvhX/HXOcZ
         oDAbl6FSSLHwUM4mVCnVQD849sKUOIAqpkj08ujmKmJ7wzd+Jz+fpZ5SLjttoF0i5ZlD
         Y0OTP80lBVQ4NrAnr9peu9C6EpX3MwX2/wQt7U1UxfTWXLkXfpXhH99nWOlmBl/kqZKD
         7AmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796545284; x=1797150084;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ttFCLqrur2Ut4NQvnSJIIGZih/D5YQ4Jh7/vUbbY92o=;
        b=ulpnnEYyDRSnujAzZdlKfv8hKGtsV8BeA4UzED+avs6dTDPkKQdGs936X8W08rftif
         Uta16KUhywFpvjJbuCL7dL7LFW8b8S9jifcrJGCwezEKkB3SM3783GA3QnA7n57dB3li
         O54K89L7iA7l8HrJiAw9vMRjp8iqlwD4dL0pXnK/mj4kvAWSgBgvUIGWamNqDrw8IOQ4
         JS35gre04acQc+KOuZCmNhQHjwUJ4oWLH6tIZKSeXN3c8UHxD1sETYFyXDrWF72y8dNV
         AupAsDuyellwRBF4Th1QZ1o7cylif69v7IkCv2Go4J9kKmVtPJ2b+0h/gTS4i0kS8Znc
         uyZg==
X-Forwarded-Encrypted: i=1; AL+hErGoFgUOGpGZt2e9cFv3RMktLto7D1zdV96YDjabSufMI+Brz0MULVWvPSAFGAGCkVB17HLNMoOExkarXHpcdHTu@lists.infradead.org
X-Gm-Message-State: AB4q+uGQ61PHGGyjFl/+hSvSqIPDXvaK8d4Q//wlEtSsB7CBF7VKWolo
	JCsEAmDZFKei5UhRy0Yfl8kocHm1xvHT2/+JNZborSG2q9pyX5aDn2xo1Qxz+OfM8ZrBUyuNtcH
	qW+ieNvgIkcJKfafXcltVrRmibNNAx44=
X-Gm-Gg: AZFdTZeMtFn4D2eDqwGhTxWrVou0vYAb/T3Ho1iFyCJB6/ZF07YtXG1Wa4YN+dD/4rE
	rEgrzTXtdrYR0M3QGLtl/5u+aVcHnDb9D5UEg65dlH7I2HX+at06LuBIwkihv1XMx7jKYdBQgB6
	ZofSuTGUV6c0p6qD9hhwXwZnO/2AVZ8CWh1X0r341fzSmX/tLo5cbj474XYMXz9CYj6juQetuoI
	ac2WLm+UnXT5btPU0aTsu56kZYtyenLkPMZqjNWr+k+bms8QKJrJJdwjiUG+TpfvfIPmk2orZhM
	XuA5l4k14VU6yyKC2J9xRrn0T4CfbyUKxbn1/xFtfWyE6j35t8c3KcsouXI3nhPINqANnfhIEwD
	tmwoM5IuW4NeCw8m9rZlCcb4XqsjIzjZ3x6s=
X-Received: by 2002:a05:6402:510e:b0:6bc:91a2:2d24 with SMTP id
 4fb4d7f45d1cf-6bcc1643a4cmr5483546a12.11.1796545283551; Sun, 06 Dec 2026
 00:21:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com>
 <CAAOJLPG=ryGbG-78Vxf=PeQmX3v2fGr1Hmr29iNn7oHyi0hjpg@mail.gmail.com> <8f39583f-b741-46c8-bfa0-984d44f4e680@roeck-us.net>
In-Reply-To: <8f39583f-b741-46c8-bfa0-984d44f4e680@roeck-us.net>
From: Sander Speetjens <sander.speetjens@gmail.com>
Date: Sun, 6 Dec 2026 09:21:17 +0100
X-Gm-Features: Aa3M54qudOqB_Wj9SMtcl1CMzEyl8qgSKknl9qcq1TTEmQFtkGcM_JT8IL2PHxo
Message-ID: <CAAOJLPF-WW58QQ+dU136ZZxOKqBdTukz29P_yyNb_HraCAer6g@mail.gmail.com>
Subject: Re: [PATCH v7 0/3] hwmon: add Raspberry Pi 5 PMIC driver
To: Guenter Roeck <linux@roeck-us.net>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Stefan Wahren <wahrenst@gmx.net>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-kernel@vger.kernel.org, 
	linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	Peter Robinson <pbrobinson@gmail.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_002126_138367_E815E9FA 
X-CRM114-Status: UNSURE (   8.32  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Guenter,

On Sun, 6 Dec 2026 at 09:08, Guenter Roeck <linux@roeck-us.net> wrote:
> This has nothing to do with preferences. I said I _can_ not apply it.
> I did not say "I prefer not to apply it".
Sorry for the imprecise wording. You are of course right, you said you
cannot apply it, not that you prefer not to.

Thanks for the clarification (and for the Ack).

Sander Speetjens

