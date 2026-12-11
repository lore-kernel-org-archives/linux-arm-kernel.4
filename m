Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD35606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 11:31:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mZxpXS1P;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VoZCnDQ5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:References:In-Reply-To
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=N2uWPIqg3Vgi0dKQoU0XyIsCcdwl2CetWnm2NsYEVIk=; b=mZxpXS1PLd+5OwmBDfP7DYq9DR
	PBRQ48Rd5AYOTdjKkI/PG5PPjMe8m4MG6Qb3n99aitJ+LPpmf9usS8ZVngzCiB8OVczrkPxcxExyk
	mvthGLGjtinrUDkpr+9YUY2IBr9dWY+MbCY13jIZpkvQGcMQBBQyLsTWcLr75WPHBz504gDMfHGfM
	HMYQEHEROQ1Cds21z4dwA+crmmbRVRPN6hLtdrmWw8wi6JOn+F/UvFi56JFUOhDSQNJh/vh/IEDu6
	xHCuMA132K+fwq4Y/V++K9breT6mEppw8AfooQ/ZSD/dtlhcyZ8fTK/U14e7ZRjVnfoDvqhrWDvKa
	gfaX6/nA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyqv-00000000ZF6-0xaI;
	Fri, 11 Dec 2026 11:31:53 +0000
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyqs-00000000ZEY-2Ik9
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 11:31:51 +0000
Received: by mail-pg1-x535.google.com with SMTP id 41be03b00d2f7-ce12f7fb764so384092a12.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 03:31:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796988709; x=1797593509; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N2uWPIqg3Vgi0dKQoU0XyIsCcdwl2CetWnm2NsYEVIk=;
        b=VoZCnDQ5CVYW5VSyhHk+I8ptY9pMpe2fDj4F65IZZp1/8tOWeXyZ7uH9zqGTO1oFo+
         qWfIhKEwSzlGal3+e8uGO49HFLo9nVW6qyZizjQUCJD9X+20g4/Ctdr5QzRKmZB73g9D
         TqvjNVpRqO9IzqN56STq+B2jZWWgj1igHCfIZXzMXcmud/kfrsYEhoVdpctzh1llWc/s
         iESB9C7hRGFVX4WJWFPkZnON/DZfusOrRgkcZRC7FN0wEv2TWMQgzpsPu/c5jjrpoPVE
         szUNY9iXI1T7togaLPA6R9dwm1o/LGYBkavnl+MZefki2tUHwGuPmdtwZ+p1p6Ecrm9G
         xJVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796988709; x=1797593509;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N2uWPIqg3Vgi0dKQoU0XyIsCcdwl2CetWnm2NsYEVIk=;
        b=ib7066svmRzHA/d5aHIFU9VNMdb4MfJwRmrckXtSJS67GeDRhwsozWVdZNEGvoZrIQ
         LhVRz9s/OPLkzkiKdod5aQOnFHBYjM6JqD23N+M42UAkADEtGlK36Dy10FDdsAMLSMU2
         QR1psA0BI4wMUO62318r2/vwQiwm56RxNZGQuytfLhBjRNX7VejWg0KaUmiZi2Q3e8NB
         KBqY4/2tG4CSWJ9g8/f+76nyeVG8gCra6xl3SlESUOFYIV9q0TFgi4xrKYXLpQQz3oDy
         /6IjJgFjIXvEj6Qno5+u5vay3EyHju3TL+0iuCVNnyLM7zKiK2Z8Pjz60hJ8plDisHbn
         YykA==
X-Forwarded-Encrypted: i=1; AL+hErF1qgzUJNOlqCzHnwVELQByatEiTSRyTMoZwF19u4UOCeKIwK04ZB5G7sgaNVgmxgIa2/ECLrSROMuoJ93gtYxE@lists.infradead.org
X-Gm-Message-State: AB4q+uGSDVFt+QGVHovTy3ozYga0wtbwRwQWajdVtv+zZcMI25IH0rFs
	sQkdI7Hkg54o2EcQGRfJyzdq0VBSzr4v+vMr9R/ACGDcfv7PGACe7IHd
X-Gm-Gg: AZFdTZeK2cNJsGHHLkmkxnJW13oPOJ0z5I97Kcd6FEn/tMdLpBm8VL3FD7S/xbeYPh3
	Nk+bG9QVFJismvLSEw4sXj3pqJWY27uEJ6sn0hWztp6DcyNdhUpfAvW8CRfwWKTRmxSOds+bzaP
	UoSOICfKM4UU47vGjhf45VTP30Qkd1WtYTL+KKqOqtClXKNpG0o+s3S50mViaba3KyGQkunUhnM
	oWq//IcECcowaYU58BG2bi6Exn4SVU7JlmpG4i4lj6Nt1z9Fyo239HX7c3hFH0hlD81XxSrOBxy
	JZC39vVC69xz1pb6gDgx0iO6glINVEcCNN2rT/rmnFT2Cdqj6UQbfLLuBlj/noDGWRWg+1zQJ7l
	e3ZpOTS4PdiymvDLggEVD2ocN6mBztN54q3pjGdWwP9FxWD+lah2gJpZ4MQKhioUc2Moi7Dfkbp
	aHuKqZxF5wHbrv0zjrjUKVzWzgCd01AM1cCqlp1ttvvKa6YHg5hNOiWtTKgVvtY8Jj+i5wQol1v
	oUSj82BO1uQ7Nd13WXMCyXk8mWY1EmdpJnX3CppuT9l29ahG1scAWf7wdkLp3ravJg4pPiMiIwV
	SD6I2At9Au+C1HDM0HniC1gPZRT6UBTSNCKlTFmvBLJZwTOcdqc73yYWEUc86ptgTpR5Tp/D4iJ
	yC24+6wRB2IleUZ2oHiQy/cMMH/hMcE7eoxU=
X-Received: by 2002:a17:90b:5650:b0:3b4:1997:3495 with SMTP id 98e67ed59e1d1-3b8ba85dc15mr2163539a91.57.1796988709537;
        Fri, 11 Dec 2026 03:31:49 -0800 (PST)
Received: from [192.168.0.254] (KD059138194111.ppp-bb.dion.ne.jp. [59.138.194.111])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf507f8esm3250972a91.14.2026.12.11.03.31.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:31:49 -0800 (PST)
From: Lee Youngjoon <getfeus@gmail.com>
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: ulfh@kernel.org, rafael@kernel.org, daniel.lezcano@kernel.org,
 christian.loehle@arm.com, krzk@kernel.org, linux-pm@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] cpuidle: psci: Skip Gaokun3 cluster power-down in s2idle
In-Reply-To: <CAPx+jO9eaUsyKuohm=zj_R1cZvPE7g3qXQJKtK8ePtz2i06BXw@mail.gmail.com>
References: <CA+m4KrBkbTK9CrQXQ5Oci0LoSJ+LisLhnRh8qj5dh=zDkOUSLw@mail.gmail.com>
 <CAPx+jO-14ZagX-mjrR26nnxmVT33gk1z_Pq_e8n_QofNWrmPag@mail.gmail.com>
 <179696968787.51584.15403150573113214875@gmail.com>
 <CAPx+jO9eaUsyKuohm=zj_R1cZvPE7g3qXQJKtK8ePtz2i06BXw@mail.gmail.com>
Date: Fri, 11 Dec 2026 20:31:46 +0900
Message-ID: <179698870685.41676.17741813469007733657@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_033150_590900_5ACE6931 
X-CRM114-Status: GOOD (  10.14  )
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

Hi Ulf,

I don't know yet whether this is a regression. On November 17, before
applying the workaround, my GK-W7X woke on a power-button press after
GNOME put it into s2idle. That was a local 7.3.4-based build with the
msm DRM driver blacklisted. Its DT described the 0x4100c344 cluster
state, but I did not trace which state was selected for that suspend.

On November 27 I reproduced the reboot with the cluster state enabled
on a diagnostic build also based on 7.3.4. The earlier wake gives me a
configuration to compare against, but I don't have a known-good
upstream release for this test or a first bad release.

I agree this needs more debugging. The first thing to check is whether
the earlier configuration actually selects the cluster state under the
same power-button test.

Best regards,
Lee Youngjoon

