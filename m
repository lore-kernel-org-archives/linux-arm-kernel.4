Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B718B606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 21:51:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e4H3wAIV;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=j8tT0lCm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:References:In-Reply-To:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SHv45oXBiAXK0z00H6dj/B96+avl9aoMUTslbfmjw/c=; b=e4H3wAIVq1cdDlIvnbnPKdwchC
	GYVf4drVPhaPjaf0CKohEbCS6PR7PH73No1Sp8vcBW7X/ulHeae4yhS9p2hNvLN/qig1XFquV8GYY
	/WxaJCqGc8/SEWqLROnoECERtBYNNFO49mRx2L4yJ400aItkj1PBHWGiD51dBdeMy20S4KjWST+tj
	SWf3yCBJh+bUOUpmQu2kzzxGa+ahEWgCQOqVYy3uRT+VH+31dtdGmX9rFMrSk2i+Q52O+PpI6ylbx
	qP1Vk755pBt6tjr2VCgZYVmU8SzUfoO/0coOATpMlMJd7cqDKyCkJ5djGpAi5tujnpcl25KFkMrlV
	VqHr9wiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xefrO-00000003hcu-4BiB;
	Fri, 18 Dec 2026 21:51:31 +0000
Received: from mail-ed1-x536.google.com ([2a00:1450:4864:20::536])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xefrG-00000003ha7-2LLA
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 21:51:29 +0000
Received: by mail-ed1-x536.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso3024032a12.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 13:51:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797630680; cv=none;
        d=google.com; s=arc-20260327;
        b=BJf7A4e4sMm4CY2KKrxyPdtK2YRzf5raiWfiL9XKwGVMa3rA4Q3BWfKx23uq6VKchd
         voujy4NkAAtXsZbOC5Yqq0lCdz4FsRzyJtK5wI1QWbboVgRQnNl8+QfFeQIqvrwB5whH
         49BHcnjffVn/l0uYa3WwoPNombTvbPNTBJFsiOTlCKHta09+8j3uslxt6+bPBp20q533
         LdGOcNF7jxLllA2zMzDVr+OfUZrlt/tBlOWncF4NxpGh4XBGPbUnn/GJdiZBuldu1tTA
         m7H1OjkTUJinasTz6nnrEDs8rYzUp5cfDPSQ+VTpiVdytZXj1/CXpi709harioCO4KpP
         32lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=SHv45oXBiAXK0z00H6dj/B96+avl9aoMUTslbfmjw/c=;
        fh=aclV5Qm48RA3bZ8xc/MJ6uZ8d9PlY6OnUo2mzuuYEVQ=;
        b=htq8nvQTwcHIBiyqhcQmAffgxgKTIkR7ZPY+SpziD2k1I6KIdLIwcud1qepEJtsP0j
         4DnHfHc2gEhhAgex+Ckc39/B+2gi7kBH7M9QyptTKuibqQhdBA1gvIXLp22yUlRi0VT1
         7zDIDZ9Gtr8uMZxSoqAqrB6zlPkqYg4x+C5gEQQtS9ZG+l+fqnnaJCldfYuMkScqNfMO
         z5wyQiju1XxXI0NIhaJpnz4mRzETawJH8/sU3IY0COPUbDkOKswZGaop8stH6CDbkxwx
         71ZDU/k/hnj/jHhpaCKAMOOg8/GKYrE1bNo3LuoHWPGQba2Ty6V1foZXFC75lu8LuCQW
         9B9g==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797630680; x=1798235480; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SHv45oXBiAXK0z00H6dj/B96+avl9aoMUTslbfmjw/c=;
        b=j8tT0lCmI0YubeYSX6WrjktPSWBwbiCT066cjXibGXM042E31hfqtAqC108N6yZU7m
         HaqFgnSdHwtq+PWDDY71nzh9neygFxTwFi+bwQ/1OjMwtJo8YG9HmbhIJKE8Yz4+BRzt
         e2+tAKLKI0gnKcGfDS4cbMEeDHfPc+/4RXD0w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797630680; x=1798235480;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SHv45oXBiAXK0z00H6dj/B96+avl9aoMUTslbfmjw/c=;
        b=lxPKBk0v5hhrpFXuMpVscxBa2XtA15gG8eyMtoJNua0KcJyFsy0NRZjKaVfHZr2I4V
         7NAwm2JIddXw3Z2yJ4m1H8c+zMKfNMD+D1oKQNtYIabOaXD5cpXDBHYJ4+ow5HMLKIgp
         EPupjnyFU7ZQnO0io412m9+NnXRD90ZlBMyJT+67FyyiAHKqzxo1KW9kRJYEMa3dQOvb
         XLjKSKRJAafsqTqW0Qmo1XD4vrHZCmMDY4p7+CPJ1amDHavlk79r+Ii8KQ14X9plyYYA
         R0nSPz1GKcrslXdqB93XImuONQg9Zqxd9PYnnwM7XdfN8yd71vkLVFn3wxwMNID/QiiL
         Ps4g==
X-Forwarded-Encrypted: i=1; AL+hErE9gDGgpuold1D4kbFAUftIgzFdExDgRj2VKblj1wfv8/JTtnwdT3PLD8D2bb3843HHbktDhBIPa98Lh9J5g+FJ@lists.infradead.org
X-Gm-Message-State: AB4q+uFz8CKOM7ATbsMAl1fgt6DAWQNPW0FK6SQFLsOMAJwS/5MjJ4gg
	Kc73DQ9vz++MUsDI/L/LUq/U3JNuww8PXfP8yzMrHmKBSWTqJlI+nMEnw6QJETACTiO5SiD2Clw
	wnxO1ZWk6h73f5vd4lB6yYqLsX3eLJbi+JNOvwjGR
X-Gm-Gg: AZFdTZcXV3PPT+d5nvmMwOrOMcE3g3cfJrz8xL2+xA3lIh54BNgOpQPBMyp4pEqG5DT
	rDyLDuENPGFY+OjxgA+kUn/KdZPLbgPNKG53nHLCdtqoVLV8dJ6zRwujHL+FrqHjjO5B6ubQuRJ
	9Q8ftWqflBhzN4RzWYsxbX57o3/2leVc+3nmMA6hSihiIaM49YXbzlC2qwFWcMTYHgr/aek2c5s
	PJxlqHBWeuryNp85bAhDIhcqEXxNNDrUy1vnrLqesrXVRy1HU/YOJKLatG+3hSVMvtWNdCQYrqC
	6vQtFXq8kHz98VAS2FfVuTITw/Mmj2cOm5IPjGAXMY1mJDC2ohhHOgIuT2v7ipMw6+Q2qeE4mYC
	X3HTSN40+LCcF3qQQaHU/2dLFip+DeUrYgK2o6cDrOj9nIxsJTVRmVs1SA0UNMvHxeiFwW5SgWw
	xa2hddPuRN8ZSt7Arw
X-Received: by 2002:a05:6402:c11b:b0:6c6:b09a:ac8c with SMTP id
 4fb4d7f45d1cf-6cb36444920mr3313398a12.39.1797630680488; Fri, 18 Dec 2026
 13:51:20 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 16:51:18 -0500
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 15:01:27 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261113210918.356261-1-dianders@chromium.org>
References: <20261113210918.356261-1-dianders@chromium.org>
From: Simon Glass <sjg@chromium.org>
Date: Fri, 18 Dec 2026 16:51:18 -0500
X-Gm-Features: Aa3M54pW3FO-g-bCz6J0XlLRi3pq81TLmfKe8aK6PK2bLkpjm7Y3c-2r5ROsBZs
Message-ID: <CAFLszTi_C+dJY6j4CF2ermA033PFBW6jMNGoYe2vstziiXLOjg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/5] arm64: Add FIT configurations for
 sc7180-trogdor and google,lga
To: dianders@chromium.org
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Julius Werner <jwerner@chromium.org>, Michal Simek <michal.simek@amd.com>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>, 
	Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	Will Deacon <will@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org, 
	Saravana Kannan <saravanak@kernel.org>, Brian Norris <briannorris@chromium.org>, 
	Abel Vesa <abelvesa@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Bjorn Andersson <andersson@kernel.org>, David Sterba <dsterba@suse.com>, 
	Jonathan Corbet <corbet@lwn.net>, Josh Poimboeuf <jpoimboe@kernel.org>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Manuel Ebner <manuelebnerli@mailbox.org>, 
	Marco Elver <elver@google.com>, Mark Rutland <mark.rutland@arm.com>, 
	Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, Nick Terrell <terrelln@fb.com>, 
	"Peter Zijlstra (Intel)" <peterz@infradead.org>, Randy Dunlap <rdunlap@infradead.org>, Rong Xu <xur@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, cros-qcom-dts-watchers@chromium.org, 
	linux-doc@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	workflows@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_135122_620208_0B349B4F 
X-CRM114-Status: GOOD (  12.20  )
X-Spam-Score: -3.0 (---)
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Doug,

On 2026-11-13T21:09:09, Douglas Anderson <dianders@chromium.org> wrote:

> 1. It uses a checked-in `.fitconfig` configuration file alongside the
>    `.dts` files to select which DTBs belong in the FIT image and to
>    associate metadata with each board's configuration in
>    `scripts/make_fit.py` [1].

Thanks for reworking this - it is a lot smaller and simpler than v1.

On v1 you said the list would need to be updated in parallel with the
Makefile but you didn't see a significantly better way to do it, and
that you wanted the list to limit which DTBs get compiled. Both are
fair, but the trogdor file shows the cost: it holds nothing but the 47
section headers already listed in qcom/Makefile, so a new trogdor
board added to the Makefile is silently left out of the FIT unless
someone also updates the .fitconfig file. Since you are reworking the
format for v3 anyway (the dtb-dir section), perhaps a section name
could be a glob such as 'sc7180-trogdor-*.dtb' ? That still limits
what is compiled, since the filter in Makefile.dtbs can take the same
pattern with % in place of * and match it against all-dtb. A family
with no per-board metadata then needs only one line, and lga can still
use one section per board. What do you think?

Regards,
Simon

